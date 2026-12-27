# PARSEC47 for MiSTer (Pinedra)

[PARSEC47](https://github.com/M-HT/parsec47), the retromodern high-speed shooter by Kenta Cho (ABA Games, 2003), on the MiSTer FPGA with [Pinedra Collection](https://github.com/pinedra-collection/collection). An unofficial port; the game is free and included.

> **A fan port.** It is made with respect for the independent spirit of the game and the work of its author. Its aim is to help more people discover titles that are usually known only to players in Japan.

![Two moments of the game](screenshot.png)

*Pictures from the same code built for the PC. [En français plus bas.](#en-français)*

It is not part of Pinedra Collection and not made by ABA Games: please report problems with it [here](https://github.com/sukoshi1507/parsec47-pinedra/issues).

## Installing

You need a MiSTer with Pinedra Collection installed and set up (`pinedra_setup` run once).

**With update_all** (keeps it up to date):

1. Download [`downloader_parsec47_pinedra.ini`](https://github.com/sukoshi1507/parsec47-pinedra/releases/latest/download/downloader_parsec47_pinedra.ini) into the SD card's top folder, next to `downloader.ini`.
2. Run `update_all`.
3. In MiSTer's menu: **Pinedra Collection**, then **PARSEC47**.

**By hand:** unpack the zip of the [latest release](https://github.com/sukoshi1507/parsec47-pinedra/releases/latest) into the SD card's top folder.

Pinedra Collection's own page of games does not show PARSEC47: start it from MiSTer's menu.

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

## Tested

On one MiSTer at 640 × 480, an automated test with a virtual controller started a game,
paused it and returned to the title. The test played both ROLL and LOCK.
The test used a simulated clock. It was then played on the same MiSTer with a gamepad: controls, sound, smoothness and saved scores were fine.

## What the patch changes
- The D-pad works, Start pauses, Select leaves a paused game.
- The game saves scores at game over and on exit. It checks both the original and current
  score formats (10 and 20) for incomplete records, invalid menu choices and locked starting
  points before using the saved selection.
- Barrages are loaded in the order of their names, not the disk's.
- Retro lines combine consecutive squares in each row or column into a single rectangle. The original stair steps and random flashes are preserved.
- A shorter sound buffer.

`bulletml_d.cpp` is new: the C functions through which the game, in D, uses the C++ library libBulletML.

## Building
Pinedra Collection's own `build.sh WORKDIR` first (runtime and the `pinedra-arm` container), then `./build.sh WORKDIR`, which adds the D compiler. `./deploy.sh WORKDIR HOST` puts it on a MiSTer.

## Credits
PARSEC47 is by Kenta Cho, the version for D 2 and SDL2 by M-HT, libBulletML by shinichiro.h. Pinedra GPU and Pinedra Collection are by catallo and their contributors. See `LICENSE-PARSEC47.txt` and `LICENSES-libraries.txt`. The port was made by sukoshi1507.

## En français

> **Portage de fan.** Cette adaptation non officielle respecte le caractère indépendant du jeu et le travail de son auteur. Son but est de faire découvrir des titres habituellement connus du seul public japonais.

Portage non officiel de PARSEC47 sur MiSTer. Il faut Pinedra Collection déjà installé. Le jeu est gratuit et fourni.

1. Mets [`downloader_parsec47_pinedra.ini`](https://github.com/sukoshi1507/parsec47-pinedra/releases/latest/download/downloader_parsec47_pinedra.ini) à la racine de la carte SD, à côté de `downloader.ini`.
2. Lance `update_all`.
3. Dans le menu du MiSTer : **Pinedra Collection**, puis **PARSEC47**.

Sans `update_all`, décompresse le zip de la dernière version à la racine de la carte SD.

A ou Y tire, B ou X ralentit et charge l'attaque spéciale, Start met en pause, Select pendant la pause revient au titre.
