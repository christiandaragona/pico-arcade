# Sophia's Pico

A tiny retro system for a Raspberry Pi Pico 2 W on the 52Pi Pico Breadboard Kit Plus.

- `apps`: small apps. The Pico picks up new and changed ones by itself when it's on Wi-Fi.
- `system`: the system itself. A file with a higher number, like `SophiasPico-3.bin`, is offered as an update in Settings.
- `source.zip`: the code. Open `SophiasPico.ino` in the Arduino IDE, set **Board** to *Raspberry Pi Pico 2W* and **Flash Size** to *4MB (Sketch: 2MB, FS: 2MB)*.

## Make an app
Add a file ending in `.lua` to `apps`:

```lua
-- name: Hello
-- about: Says hello.
-- color: FF66CC

local x = 200

function update(dt)                    -- dt is the seconds since last time
  local sx = stick()
  x = x + sx * 200 * dt
  if btn("ok") then beep(880, 50) end
  if btn("back") then exit() end
end

function draw()
  cls(0x000000)
  text("HELLO", x, 140, 0xFF66CC, 3)
end
```

| Function | What it does |
|---|---|
| `cls(color)` | Fill the screen |
| `rect(x, y, w, h, color)`, `box(...)` | Solid or outlined box |
| `circle(x, y, r, color)`, `line(x1, y1, x2, y2, color)` | Shapes |
| `text(words, x, y, color, size, align)` | Text. align: 0 left, 1 center, 2 right |
| `textw(words, size)` | Width of some text |
| `wrap(words, x, y, width, color, size, letters)` | Text on several lines. Returns the height |
| `btn(name)` | True once when pressed: `ok back up down left right`. `okheld` while held |
| `stick()` | Joystick x and y, from -1 to 1 |
| `beep(pitch, ms)`, `rnd(n)`, `time()` | Sound, random 1 to n, seconds since start-up |
| `day()` | A number that changes daily, or nil if the date isn't known |
| `save(words)`, `load()` | Keep up to 1,000 characters |
| `exit()` | Close the app |
| `W`, `H` | Screen size, 480 by 320 |

Uses Lua (MIT License) and GNU Unifont (SIL Open Font License 1.1).
