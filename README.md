# Gunroar for MiSTer (Pinedra)

[Gunroar](https://github.com/M-HT/gunroar), the 360-degree gunboat shooter by Kenta Cho (ABA Games, 2005), on the MiSTer FPGA with [Pinedra Collection](https://github.com/pinedra-collection/collection). An unofficial port; the game is free and included.

![Two moments of the game](screenshot.png)

*Pictures from the same code built for the PC. [En français plus bas.](#en-français)*

It is not part of Pinedra Collection and not made by ABA Games: please report problems with it [here](https://github.com/sukoshi1507/gunroar-pinedra/issues).

## Installing

You need a MiSTer with Pinedra Collection installed and set up (`pinedra_setup` run once).

**With update_all** (keeps it up to date):

1. Download [`downloader_gunroar_pinedra.ini`](https://github.com/sukoshi1507/gunroar-pinedra/releases/latest/download/downloader_gunroar_pinedra.ini) into the SD card's top folder, next to `downloader.ini`.
2. Run `update_all`.
3. In MiSTer's menu: **Pinedra Collection**, then **Gunroar**.

**By hand:** unpack the zip of the [latest release](https://github.com/sukoshi1507/gunroar-pinedra/releases/latest) into the SD card's top folder.

Pinedra Collection's own page of games does not show Gunroar: start it from MiSTer's menu.

## Playing

| | Pad | Keyboard |
|---|---|---|
| Move | D-pad or left stick | Arrows |
| Fire guns (hold: keep the direction), choose | A, Y | Z |
| Lance | B, X | X |
| Next mode, in the title | Down | Down |
| Pause | Start | P |
| Back to the title | Select, while paused | Esc |

Modes: NORMAL; TWIN STICK (left stick steers, right stick fires); DOUBLE PLAY (a boat on each stick); MOUSE. The last game is replayed behind the title.

Scores (`gr.prf`) and the last replay are kept in `games/pinedra/gunroar`, on the drive Pinedra Collection uses for its games.

## Tested

Early version: on one MiSTer it starts, loads its music and closes properly. The pad, twin sticks included, and the saved scores were checked with the PC build. Other MiSTers, processor speeds, 15 kHz CRTs and resolutions have not been checked. Reports are welcome.

## Removing

Take `downloader_gunroar_pinedra.ini` off the card, then delete `pinedra/gunroar`, `pinedra/cores.d/gunroar.txt` and `_Pinedra Collection/Gunroar.mgl`.

## What the patch changes
- The D-pad works, Start pauses, Select leaves a paused game.
- Scores are saved at each game over, first thing on leaving, and never half written.
- Music is loaded in the order of its names: the first piece is the boss's.
- Full screen by default, a shorter sound buffer, less work for D's garbage collector.

## Building
Pinedra Collection's own `build.sh WORKDIR` first (runtime and the `pinedra-arm` container), then `./build.sh WORKDIR`, which adds the D compiler. `./deploy.sh WORKDIR HOST` puts it on a MiSTer.

## Credits
Gunroar is by Kenta Cho, the version for D 2 and SDL2 by M-HT. Pinedra GPU and Pinedra Collection are by catallo and their contributors. See `LICENSE-Gunroar.txt` and `LICENSES-libraries.txt`. The port was made by sukoshi1507.

## En français

Portage non officiel de Gunroar sur MiSTer. Il faut Pinedra Collection déjà installé. Le jeu est gratuit et fourni.

1. Mets [`downloader_gunroar_pinedra.ini`](https://github.com/sukoshi1507/gunroar-pinedra/releases/latest/download/downloader_gunroar_pinedra.ini) à la racine de la carte SD, à côté de `downloader.ini`.
2. Lance `update_all`.
3. Dans le menu du MiSTer : **Pinedra Collection**, puis **Gunroar**.

Sans `update_all`, décompresse le zip de la dernière version à la racine de la carte SD.

A ou Y tire, B ou X lance la lance, Start met en pause, Select pendant la pause revient au titre. En mode TWIN STICK, le stick gauche dirige et le droit tire.
