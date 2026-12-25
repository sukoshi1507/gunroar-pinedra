# Gunroar for MiSTer (Pinedra)

[Gunroar](https://github.com/M-HT/gunroar), the 360-degree gunboat shooter by Kenta Cho (ABA Games, 2005), on the MiSTer FPGA with [Pinedra Collection](https://github.com/pinedra-collection/collection). An unofficial port; the game is free and included.

![Two moments of the game](screenshot.png)

*Pictures from the same code built for the PC.*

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

## What the patch changes
- The D-pad works, Start pauses, Select leaves a paused game.
- Scores are saved at each game over, first thing on leaving, and never half written.
- Music is loaded in the order of its names: the first piece is the boss's.
- Full screen by default, a shorter sound buffer, less work for D's garbage collector.

## Building
Pinedra Collection's own `build.sh WORKDIR` first (runtime and the `pinedra-arm` container), then `./build.sh WORKDIR`, which adds the D compiler. `./deploy.sh WORKDIR HOST` puts it on a MiSTer.

## Credits
Gunroar is by Kenta Cho, the version for D 2 and SDL2 by M-HT. Pinedra GPU and Pinedra Collection are by catallo and their contributors. See `LICENSE-Gunroar.txt` and `LICENSES-libraries.txt`. The port was made by sukoshi1507.
