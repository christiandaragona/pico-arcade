-- name: Daily Facts
-- about: Space, history, quotes and System of a Down. New one every few seconds.
-- color: 66FFAA
-- icon: 000003C00C30130814087FFE8001B33380017FFE081012482244024004200000

local cats = {
  { "SPACE & ALIENS", 0x66FFAA, {
    "A day on Venus is longer than its year. It takes 243 Earth days to spin once, but only 225 to circle the Sun.",
    "In 1977 an Ohio telescope picked up a strong 72-second radio signal from space. An astronomer wrote \"Wow!\" beside it. It has never been heard again.",
    "Footprints on the Moon could last for millions of years, because there is no wind or rain to wipe them away.",
    "Each Voyager spacecraft carries a golden record for aliens, with greetings in 55 languages, music and sounds of Earth.",
    "In 1974 scientists beamed a message toward a star cluster about 25,000 light-years away. Any reply is a very long way off.",
    "In 2017 astronomers spotted 'Oumuamua, the first object ever seen passing through our solar system from another star.",
    "The Fermi paradox: the galaxy is so old and so big that aliens seem likely. So where is everybody?",
    "Jupiter's moon Europa may hold more water under its ice than all of Earth's oceans.",
    "Saturn's moon Enceladus sprays plumes of water into space from an ocean hidden under its ice.",
    "Sunlight takes about 8 minutes and 20 seconds to reach you.",
    "A teaspoon of neutron star would weigh billions of tons.",
    "Tardigrades, tiny animals smaller than a grain of sand, have survived being exposed to open space.",
    "In 1947 the Army announced it had recovered a \"flying disc\" near Roswell, then said it was a balloon. Decades later it was tied to a secret project that listened for Soviet nuclear tests.",
    "The CIA only openly acknowledged Area 51 in 2013. It was used to test secret spy planes like the U-2.",
    "Olympus Mons on Mars is about two and a half times as tall as Mount Everest.",
    "Saturn is less dense than water. In a big enough bathtub, it would float.",
    "The Space Station circles Earth about every 90 minutes, so its crew sees around 16 sunrises a day.",
    "In 1054, Chinese astronomers saw a new star bright enough to see by day. It was an exploding star, and its remains are now the Crab Nebula.",
    "Astronomers have confirmed thousands of planets around other stars. The first one found circling a star like our Sun was announced in 1995.",
    "In 1961 Frank Drake wrote an equation to estimate how many alien civilizations we might be able to talk to. We still don't know most of its numbers.",
    "Jupiter's Great Red Spot is a storm wider than the whole Earth.",
    "You could fit about a million Earths inside the Sun.",
  } },
  { "HISTORY", 0xFFC24D, {
    "Cleopatra lived closer in time to the Moon landing than to the building of the Great Pyramid.",
    "People were teaching at Oxford before the Aztecs founded their capital, Tenochtitlan.",
    "The shortest war in history was between Britain and Zanzibar in 1896. It lasted less than an hour.",
    "In 1932 Australia sent soldiers with machine guns to fight emus. The emus mostly got away.",
    "Woolly mammoths were still living on a remote Arctic island when the Great Pyramid was built.",
    "Kingston, New York was the state's first capital, in 1777. The British burned it that October.",
    "Pirates once kidnapped Julius Caesar. He laughed at the ransom and told them to ask for more.",
    "In 1518 people in Strasbourg started dancing and couldn't stop. It went on for weeks.",
    "In 1919 a giant tank burst in Boston and sent a wave of molasses through the streets.",
    "The fax machine was patented in 1843, more than 30 years before the telephone.",
    "Vikings reached North America about 500 years before Columbus.",
    "Nintendo began in 1889, making playing cards in Kyoto.",
    "Divers found a 2,000-year-old geared machine in a Greek shipwreck. It could predict eclipses.",
    "In World War II a bear named Wojtek was enlisted in the Polish army and helped carry ammunition crates.",
    "The U.S. Ghost Army fooled the enemy in World War II with inflatable tanks and sound effects.",
    "Film star Hedy Lamarr co-invented a radio-hopping system in 1942. Similar ideas are used in Bluetooth.",
    "In 1945 the women of the 6888th Postal Battalion cleared about 17 million pieces of backed-up Army mail in three months, half the time expected.",
    "Ada Lovelace published what many call the first computer program in 1843, for a machine that was never finished.",
    "The Apollo computer that guided astronauts to the Moon had about 4 KB of working memory. This Pico has 130 times more.",
    "The Eiffel Tower was only meant to stand for 20 years.",
    "In the 1830s ketchup was sold in the U.S. as medicine.",
    "The first man across the line in the 1904 Olympic marathon had ridden part of the way in a car.",
  } },
  { "QUOTES", 0x6FC8FF, {
    "We are all in the gutter, but some of us are looking at the stars.\n\n- Oscar Wilde",
    "We are such stuff as dreams are made on.\n\n- Shakespeare, The Tempest",
    "Hitch your wagon to a star.\n\n- Ralph Waldo Emerson",
    "I am no bird; and no net ensnares me.\n\n- Charlotte Bronte, Jane Eyre",
    "I am not afraid of storms, for I am learning how to sail my ship.\n\n- Louisa May Alcott, Little Women",
    "It's no use going back to yesterday, because I was a different person then.\n\n- Lewis Carroll, Alice in Wonderland",
    "I am large, I contain multitudes.\n\n- Walt Whitman",
    "There is no charm equal to tenderness of heart.\n\n- Jane Austen, Emma",
    "If there is no struggle, there is no progress.\n\n- Frederick Douglass",
    "Well done is better than well said.\n\n- Benjamin Franklin",
    "I know not all that may be coming, but be it what it will, I'll go to it laughing.\n\n- Herman Melville, Moby-Dick",
    "Thence we came forth to rebehold the stars.\n\n- Dante, Inferno",
    "If I have seen further it is by standing on the shoulders of giants.\n\n- Isaac Newton",
    "Not till we are lost do we begin to find ourselves.\n\n- from Thoreau's Walden",
    "That's one small step for man, one giant leap for mankind.\n\n- Neil Armstrong, on the Moon",
    "Though she be but little, she is fierce.\n\n- Shakespeare, A Midsummer Night's Dream",
    "The only thing we have to fear is fear itself.\n\n- Franklin D. Roosevelt",
    "A journey of a thousand miles begins with a single step.\n\n- Tao Te Ching",
  } },
  { "SYSTEM OF A DOWN", 0xFF6B6B, {
    "The band formed in Glendale, California in 1994.",
    "All four members come from Armenian families.",
    "The name comes from a poem by guitarist Daron Malakian called \"Victims of a Down\".",
    "Before System of a Down, Serj, Daron and Shavo were in a band called Soil.",
    "Shavo wanted \"System\" instead of \"Victims\" in the name, partly because he thought more people would like it.",
    "The first album came out in 1998 and was produced by Rick Rubin.",
    "Toxicity came out in September 2001 and went to number one in the U.S.",
    "Mezmerize and Hypnotize both came out in 2005, and both went to number one.",
    "\"B.Y.O.B.\" won the Grammy for Best Hard Rock Performance in 2006.",
    "Steal This Album! from 2002 was made to look like a burned CD with marker on it.",
    "In 2015 they played a free concert in Yerevan, Armenia, 100 years after the Armenian genocide.",
    "In 2020 they released \"Protect the Land\" and \"Genocidal Humanoidz\", their first new songs in 15 years, to raise money for Armenia.",
    "Three of their albums reached number one in the U.S.",
    "Singer Serj Tankian was born in Beirut, Lebanon. Bassist Shavo Odadjian was born in Yerevan, Armenia.",
    "Daron Malakian also started the band Scars on Broadway.",
    "Serj Tankian runs his own record label, called Serjical Strike.",
  } },
}

local MIX = #cats + 1        -- the last page mixes everything
local cat = tonumber(load() or "") or MIX
if cat < 1 or cat > MIX then cat = MIX end
local c, n = 1, 1            -- what's on screen
local age, paused, past = 0, false, {}
local stars = {}
for i = 1, 26 do stars[i] = { rnd(W), 40 + rnd(H - 80), rnd(3) } end

local function nextOne()
  past[#past + 1] = { c, n }
  if #past > 40 then table.remove(past, 1) end
  local oc, on = c, n
  repeat
    c = cat == MIX and rnd(#cats) or cat
    n = rnd(#cats[c][3])
  until c ~= oc or n ~= on
  age = 0
end
nextOne()
past = {}

function update(dt)
  if btn("left") then cat = (cat - 2) % MIX + 1; nextOne(); beep(700, 30); save(tostring(cat)) end
  if btn("right") then cat = cat % MIX + 1; nextOne(); beep(900, 30); save(tostring(cat)) end
  if btn("ok") or btn("down") then nextOne(); beep(1200, 25) end
  if btn("up") and #past > 0 then
    local p = table.remove(past)
    c, n, age = p[1], p[2], 0
    beep(500, 25)
  end
  if btn("back") then exit() end
  local s = cats[c][3][n]
  age = age + dt
  if age > 5 + #s * 0.085 then nextOne() end   -- longer facts stay up longer
  for _, p in ipairs(stars) do
    p[1] = p[1] - p[3] * 9 * dt
    if p[1] < 0 then p[1] = W; p[2] = 40 + rnd(H - 80) end
  end
end

function draw()
  cls(0x06060F)
  for _, p in ipairs(stars) do rect(p[1] // 1, p[2], p[3] > 2 and 2 or 1, p[3] > 2 and 2 or 1, p[3] > 1 and 0x8888AA or 0x444466) end
  local k = cats[c]
  local col, s = k[2], k[3][n]
  rect(0, 0, W, 34, col)
  text(k[1], 14, 7, 0x06060F, 1)
  text(cat == MIX and "< MIX >" or "< ONLY THESE >", W - 14, 7, 0x06060F, 1, 2)
  -- big letters if it fits, smaller if not
  local size = wrap(s, 24, 0, W - 48, 0, 2, 0) <= 216 and 2 or 1
  local h = wrap(s, 24, 0, W - 48, 0, size, 0)
  wrap(s, 24, 46 + (232 - h) // 2, W - 48, 0xF4F4FF, size, (age * 45) // 1)
  local all = 5 + #s * 0.085
  rect(0, H - 34, (W * (1 - age / all)) // 1, 2, col)
  text("BTN1 next   UP last one   LEFT/RIGHT topic", W // 2, H - 26, 0x8888AA, 1, 1)
end
