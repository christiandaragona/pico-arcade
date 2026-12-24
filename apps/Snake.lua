-- name: Snake
-- about: Eat, grow, don't bite yourself. Your best score is saved.
-- color: 8CFF66
-- icon: 00003FE07FF06070603060007FF03FF80018001860387FD03FC0000200070002

local C, TOP = 20, 40
local COLS, ROWS = W // C, (H - TOP) // C
local best = tonumber(load() or "") or 0
local body, dx, dy, nx, ny, food, score, wait, state

local function on(x, y, n)
  for k = 1, n do if body[k][1] == x and body[k][2] == y then return true end end
end
local function newFood()
  repeat food = { rnd(COLS) - 1, rnd(ROWS) - 1 } until not on(food[1], food[2], #body)
end
local function start()
  body = {}
  for k = 0, 3 do body[#body + 1] = { 8 - k, 7 } end
  dx, dy, nx, ny, score, wait = 1, 0, 1, 0, 0, 0
  newFood()
end
start()
state = "title"

local function step()
  dx, dy = nx, ny
  local x, y = body[1][1] + dx, body[1][2] + dy
  local eat = x == food[1] and y == food[2]
  if x < 0 or y < 0 or x >= COLS or y >= ROWS or on(x, y, #body - (eat and 0 or 1)) then
    state = "over"
    beep(330, 150) beep(220, 300)
    if score > best then best = score; save(tostring(best)) end
    return
  end
  table.insert(body, 1, { x, y })
  if eat then
    score = score + 1
    beep(1319, 50) beep(1760, 80)
    newFood()
  else table.remove(body) end
end

function update(dt)
  if state ~= "play" then
    if btn("ok") then if state ~= "pause" then start() end; state = "play"; beep(880, 60) end
    if btn("back") then exit() end
    return
  end
  if btn("back") then state = "pause"; return end
  if nx == dx and ny == dy then
    if btn("up") and dy == 0 then nx, ny = 0, -1
    elseif btn("down") and dy == 0 then nx, ny = 0, 1
    elseif btn("left") and dx == 0 then nx, ny = -1, 0
    elseif btn("right") and dx == 0 then nx, ny = 1, 0 end
  end
  wait = wait + dt
  local speed = math.max(0.075, 0.19 - score * 0.003)
  if wait >= speed then wait = wait - speed; step() end
end

function draw()
  cls(0x061206)
  rect(0, 0, W, 34, 0x8CFF66)
  text("SCORE " .. score, 14, 7, 0x061206, 1)
  text("BEST " .. best, W - 14, 7, 0x061206, 1, 2)
  for y = 0, ROWS - 1 do for x = 0, COLS - 1 do rect(x * C + 9, TOP + y * C + 9, 2, 2, 0x1B3A1B) end end
  rect(food[1] * C + 4, TOP + food[2] * C + 4, C - 8, C - 8, 0xFF5577)
  rect(food[1] * C + 9, TOP + food[2] * C + 1, 3, 4, 0x8CFF66)
  for k = #body, 1, -1 do
    local b = body[k]
    rect(b[1] * C + 1, TOP + b[2] * C + 1, C - 2, C - 2, k == 1 and 0xD8FFC8 or (k % 2 == 0 and 0x5FCC44 or 0x8CFF66))
  end
  local h = body[1]
  rect(h[1] * C + 5, TOP + h[2] * C + 6, 3, 4, 0x061206)
  rect(h[1] * C + 12, TOP + h[2] * C + 6, 3, 4, 0x061206)
  if state ~= "play" then
    rect(90, 100, 300, 130, 0x061206)
    box(90, 100, 300, 130, 0x8CFF66)
    box(93, 103, 294, 124, 0x8CFF66)
    text(state == "title" and "SNAKE" or state == "pause" and "PAUSED" or "GAME OVER", W // 2, 118, 0xD8FFC8, 2, 1)
    text(state == "pause" and "BTN1 keep going" or "BTN1 play", W // 2, 168, 0xFFFFFF, 1, 1)
    text("BTN2 leave", W // 2, 194, 0x8CFF66, 1, 1)
  end
end
