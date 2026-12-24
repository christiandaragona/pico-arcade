# Pico Arcade

Games for a Raspberry Pi Pico 2 W on the 52Pi Pico Breadboard Kit Plus.
The Pico lists everything in the `games` folder automatically.

## Add a game
1. In the Arduino IDE, set **Tools > Board** to *Raspberry Pi Pico 2W* and **Tools > Flash Size** to *4MB (Sketch: 2MB, FS: 2MB)*.
2. Start the sketch with `#define GAME_NAME "My Game"` and `#include <PicoArcade.h>`.
3. Choose **Sketch > Export Compiled Binary**.
4. Rename the `.bin` file to match the game's name, with dashes for spaces (`My-Game.bin`), and upload it to `games`.

Next time you open the arcade menu (hold BTN2), the game is listed as NEW.

Only add `.bin` files built for the Pico 2 W with PicoArcade. Without it, a game has no arcade menu, and you'd need a USB cable to switch back.

`source.zip` holds the code for Pico Pal, Snake and the PicoArcade library. The library goes in your `Arduino/libraries` folder.

The font is Fredoka, under the SIL Open Font License 1.1.
