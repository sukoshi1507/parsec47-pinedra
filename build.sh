#!/bin/bash
# build.sh WORKDIR - PARSEC47 (Kenta Cho, 2003) for the MiSTer, shown through the Pinedra GPU.
# WORKDIR has Pinedra Collection's runtime (its own build.sh WORKDIR puts it there) and the
# container image pinedra-arm exists. The Dockerfile here adds the D compiler to it (pinedra-arm-d).
#
# PARSEC47: M-HT's version for D 2 and SDL2, github.com/M-HT/parsec47 at 5ed5ed3, with
# parsec47-pinedra.patch (see README.md). libBulletML: the sources in github.com/ledyba/noiz2sa at 15a7392,
# which the game calls through bulletml_d.cpp.
# Out: WORKDIR/parsec47-card/, the files as they go onto the MiSTer's card.
# With COLLECTION=1: WORKDIR/parsec47-mister/, the program alone for Pinedra Collection.
set -euo pipefail
HERE=$(cd "$(dirname "$0")" && pwd)
W=$(cd "${1:?WORKDIR}" && pwd)
[ -f "$W/runtime/lib/libSDL2-2.0.so.0" ] || { echo "no runtime in $W: run Pinedra Collection's build.sh $W first"; exit 1; }
docker image inspect pinedra-arm-d > /dev/null 2>&1 || docker build -t pinedra-arm-d - < "$HERE/Dockerfile"
rm -rf "$W/parsec47-src" "$W/parsec47-obj" && git init -q "$W/parsec47-src" && mkdir "$W/parsec47-obj"
git -C "$W/parsec47-src" config core.autocrlf false
git -C "$W/parsec47-src" fetch -q --depth 1 https://github.com/M-HT/parsec47.git 5ed5ed3be58f8f69e154d98e69938d56c6029f4f
git -C "$W/parsec47-src" checkout -q FETCH_HEAD
git -C "$W/parsec47-src" apply --whitespace=nowarn "$HERE/parsec47-pinedra.patch"
rm -rf "$W/parsec47-bulletml" && git init -q "$W/parsec47-bulletml"
git -C "$W/parsec47-bulletml" config core.autocrlf false
git -C "$W/parsec47-bulletml" fetch -q --depth 1 https://github.com/ledyba/noiz2sa.git 15a739226b3a3bda2639d99ce61b5f69afd9f178
git -C "$W/parsec47-bulletml" checkout -q FETCH_HEAD
cp "$HERE/bulletml_d.cpp" "$W/parsec47-bulletml/"

docker run --rm --network none -u "$(id -u):$(id -g)" -v "$W:/w" -w /w/parsec47-src/sources pinedra-arm-d bash -euo pipefail -c '
ARCH="-mcpu=cortex-a9 -mfpu=neon -mfloat-abi=hard" O=/w/parsec47-obj
export FLAGS="-O2 -frelease -fdata-sections -ffunction-sections -fno-section-anchors $ARCH -Iimport -Isrc -fversion=BindSDL_Static -fversion=SDL_201 -fversion=SDL_Mixer_202"
find import src -name "*.d" ! -name dirent.d | xargs -P "$(nproc)" -I{} sh -c "arm-linux-gnueabihf-gdc-10 \$FLAGS -c -o $O/\$(echo {} | tr / _).o {}"
B=/w/parsec47-bulletml/src/bulletml
for f in /w/parsec47-bulletml/bulletml_d.cpp $B/bulletmlparser-tinyxml.cpp $B/bulletmlparser.cpp $B/bulletmltree.cpp $B/calc.cpp \
    $B/formula-variables.cpp $B/bulletmlrunner.cpp $B/bulletmlrunnerimpl.cpp $B/tinyxml/tinyxml.cpp $B/tinyxml/tinyxmlparser.cpp \
    $B/tinyxml/tinyxmlerror.cpp; do
    arm-linux-gnueabihf-g++ -O2 $ARCH -fsigned-char -w -std=gnu++98 -include cstring -include cstdlib -include cstdio \
        -I$B -c -o $O/xx_$(basename $f .cpp).o $f
done
arm-linux-gnueabihf-gdc-10 $ARCH -o $O/parsec47 $O/*.o -Wl,--gc-sections -static-libphobos -static-libgcc \
    -L/w/runtime/lib -Wl,-rpath-link,/w/runtime/lib -lGL -lSDL2_mixer -lSDL2 "$(arm-linux-gnueabihf-g++ -print-file-name=libstdc++.a)"
arm-linux-gnueabihf-strip $O/parsec47
'
# Collection installs the player's assets separately and generates the menu entry.
if [[ ${COLLECTION:-0} == 1 ]]; then
    G="$W/parsec47-mister"
    mkdir "$G"
    cp "$W/parsec47-obj/parsec47" "$HERE/run.sh" "$HERE/VERSION" "$HERE/LICENSE-PARSEC47.txt" "$HERE/LICENSES-libraries.txt" "$G/"
    chmod +x "$G/run.sh" "$G/parsec47"
    exit 0
fi
C=$W/parsec47-card G=$W/parsec47-card/pinedra/parsec47
rm -rf "$C"
mkdir -p "$G/data" "$C/pinedra/cores.d" "$C/_Pinedra Collection"
cp "$W/parsec47-obj/parsec47" "$HERE/run.sh" "$HERE/VERSION" "$HERE/LICENSE-PARSEC47.txt" "$HERE/LICENSES-libraries.txt" "$G/"
chmod +x "$G/run.sh" "$G/parsec47"
for d in images sounds large largemove middle middlebackmove middlemove middlesub middlesub_lock morph morph_lock \
    small small_lock smallmove smallsidemove; do cp -r "$W/parsec47-src/$d" "$G/data/"; done
echo 'p_PARSEC47|/media/fat/pinedra/parsec47/run.sh' > "$C/pinedra/cores.d/parsec47.txt"
printf '<mistergamedescription>\n  <rbf>%s</rbf>\n  <setname>p_PARSEC47</setname>\n</mistergamedescription>\n' \
    'pinedra/config/Pinedra Collection' > "$C/_Pinedra Collection/PARSEC47.mgl"
ls -l "$G"; du -sh "$C"
