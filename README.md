# PARSEC47 for MiSTer (Pinedra)

[PARSEC47](https://github.com/M-HT/parsec47), the retromodern high-speed shooter by Kenta Cho (ABA Games, 2003), on the MiSTer FPGA with [Pinedra Collection](https://github.com/pinedra-collection/collection). An unofficial port; the game is free and included.

![Two moments of the game](screenshot.png)

*Pictures from the same code built for the PC.*

## Playing

The stages are endless and made at random. The game goes on until all ships are lost.

| | Pad | Keyboard |
|---|---|---|
| Move, choose the difficulty | D-pad or left stick | Arrows |
| Shoot, start | A, Y | Z |
| Slow down and special; change the mode in the title | B, X | X |
| Pause | Start | P |
| Back to the title | Select, while paused | |
| Quit | QUIT in the title, or MiSTer's menu | Esc |

- **ROLL:** hold the special to charge the roll shot, let go to fire it.
- **LOCK:** hold the special to fire lasers that lock on the enemies ahead.

An extra ship comes at 200,000 points, then at 500,000 and every 500,000 after that. The scores (`p47.prf`) are kept in `games/pinedra/parsec47`, on the drive Pinedra Collection uses for its games.

## What the patch changes
- The D-pad works, Start pauses, Select leaves a paused game.
- Scores are saved at each game over, first thing on leaving, and never half written.
- Barrages are loaded in the order of their names, not the disk's.
- A shorter sound buffer.

`bulletml_d.cpp` is new: the C functions through which the game, in D, uses the C++ library libBulletML.

## Building
Pinedra Collection's own `build.sh WORKDIR` first (runtime and the `pinedra-arm` container), then `./build.sh WORKDIR`, which adds the D compiler. `./deploy.sh WORKDIR HOST` puts it on a MiSTer.

## Credits
PARSEC47 is by Kenta Cho, the version for D 2 and SDL2 by M-HT, libBulletML by shinichiro.h. Pinedra GPU and Pinedra Collection are by catallo and their contributors. See `LICENSE-PARSEC47.txt` and `LICENSES-libraries.txt`. The port was made by sukoshi1507.
