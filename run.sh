#!/bin/sh
# PARSEC47 on the Pinedra GPU (the Pinedra core loaded). The game's files come with the
# program, in data/. The scores (p47.prf) go to the game's data folder, games/pinedra/parsec47 on the
# drive Pinedra Collection uses.
cd "$(dirname "$0")" || exit 1
PKG=$PWD
export LD_LIBRARY_PATH=/media/fat/pinedra/lib
[ -f /media/fat/pinedra/settings.sh ] && . /media/fat/pinedra/settings.sh "${PND_GAME:-parsec47}"
[ "${pnd_data_ok-1}" ] || exit 1
D=${pnd_data:-/media/fat/games/pinedra/parsec47}
mkdir -p "$D" || exit 1
export PARSEC47_PREF="$D/p47.prf"
export PND_MODE="${PND_MODE:-${pnd_w:-640}x${pnd_h:-480}}"
[ "${pnd_fps:-0}" = 1 ] && export PND_HUD="${PND_HUD-1}"
cd "$PKG/data" || { echo "PARSEC47's files are not in $PKG/data" >&2; exit 1; }
exec "$PKG/parsec47" "$@"
