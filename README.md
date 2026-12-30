# F1 Racing

Two-player split-screen racing game using C++ and raylib.

## Play

Run F1Racing.exe on Windows. Choose a circuit and cars before starting.

- Player 1 uses WASD
- Player 2 uses arrow keys
- Tab switches the player in car selection
- Enter confirms selections
- K changes circuit
- M changes cars
- R restarts the race
- F11 toggles fullscreen
- V mutes or unmutes sound
- Esc exits

## Build

Install CMake 3.22 or newer and the MSYS2 UCRT64 C/C++ toolchain. Open PowerShell in this folder and run:

    .\build.ps1

The script uses C:\msys64\ucrt64\bin if available. Otherwise ensure cmake, gcc, g++ and mingw32-make are on PATH. The executable is written to F1Racing.exe.

The bundled raylib source is under raylib/. The engine recording is embedded in engine_recording.h. See AUDIO-CREDITS.txt for attribution and raylib/LICENSE for the library license.
