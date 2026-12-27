#!/bin/sh
# Collection keeps imported data and saves on the selected drive.
# The separate legacy card still supplies its own data directory.
fail() { echo "parsec47: $*" >&2; exit 1; }
cd "$(dirname "$0")" || fail "Cannot open the program folder."
PKG=$PWD
export LD_LIBRARY_PATH=/media/fat/pinedra/lib
[ -f /media/fat/pinedra/settings.sh ] && . /media/fat/pinedra/settings.sh "${PND_GAME:-parsec47}"
[ "${pnd_data_ok-1}" ] || fail "Check the selected drive for the data folder."
D=${pnd_data:-/media/fat/games/pinedra/parsec47}
export PARSEC47_PREF="$D/p47.prf"
export PND_VSYNC="${PND_VSYNC:-1}"
export PND_MODE="${PND_MODE:-${pnd_w:-640}x${pnd_h:-480}}"
[ "${pnd_fps:-0}" = 1 ] && export PND_HUD="${PND_HUD-1}"
data="$D"
if [ ! -d "$D/images" ] && [ -d "$PKG/data" ]; then
    data="$PKG/data"
fi
# Check one required file per folder, including on legacy cards.
for f in images/title.bmp sounds/bossdst.wav large/57way.xml largemove/down.xml middle/2round.xml \
    middlebackmove/up.xml middlemove/back.xml middlesub/shot.xml middlesub_lock/shot.xml morph/248shot.xml \
    morph_lock/248shot.xml small/shot.xml small_lock/shot.xml smallmove/248shot.xml \
    smallsidemove/3waychase.xml; do
    [ -f "$data/$f" ] && [ -s "$data/$f" ] || fail "Missing or empty $f in $data. Use Get the game in Pinedra Collection."
done
mkdir -p "$D" || fail "Cannot create the save folder under $D."
[ -x "$PKG/parsec47" ] || fail "The program is missing or not executable."
cd "$data" || fail "Install the game files in $data."
exec "$PKG/parsec47" "$@"
