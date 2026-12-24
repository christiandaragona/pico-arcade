-- name: World Word
-- about: A word of the day from a random language somewhere on Earth.
-- color: FFB84D
-- icon: 07E01998224444224422FFFF881188118811FFFF442244222244199807E00000

-- word, how to say it, language, meaning
local words = {
  { "saudade", "sow-DAH-jee", "Portuguese", "A deep longing for someone or something you love that is far away or gone." },
  { "hygge", "HOO-guh", "Danish", "A warm, cozy feeling of being comfortable with good company." },
  { "Fernweh", "FAIRN-vay", "German", "An ache to be somewhere far away. The opposite of homesickness." },
  { "木漏れ日", "komorebi", "Japanese", "Sunlight shining through the leaves of trees." },
  { "積ん読", "tsundoku", "Japanese", "Buying books and letting them pile up unread." },
  { "lagom", "LAH-gom", "Swedish", "Not too much, not too little. Just right." },
  { "sisu", "SEE-soo", "Finnish", "Grit and determination when things look impossible." },
  { "sobremesa", "so-breh-MEH-sah", "Spanish", "The time spent talking at the table after a meal is over." },
  { "abbiocco", "ab-BYOK-ko", "Italian", "The sleepy feeling after a big meal." },
  { "μεράκι", "meh-RAH-kee", "Greek", "Putting your love and soul into something you do." },
  { "gökotta", "YUH-koo-tah", "Swedish", "Getting up early to go out and hear the first birds sing." },
  { "utepils", "OOT-eh-pilss", "Norwegian", "A beer enjoyed outside on a sunny day." },
  { "gezellig", "heh-ZELL-ikh", "Dutch", "Cozy, friendly and good to be part of." },
  { "dépaysement", "day-pay-eez-MAHN", "French", "The strange feeling of being far from your own country." },
  { "flâner", "flah-NAY", "French", "To stroll around with no goal, just enjoying the city." },
  { "ubuntu", "oo-BOON-too", "Zulu", "Shared humanity: a person is a person through other people." },
  { "눈치", "nunchi", "Korean", "The knack of sensing what others are thinking and feeling." },
  { "정", "jeong", "Korean", "The deep bond that grows between people over time." },
  { "缘分", "yuan fen", "Chinese", "The fate that brings two people together." },
  { "加油", "jia you", "Chinese", "\"Add oil!\" A cheer that means keep going, you can do it." },
  { "тоска", "tas-KAH", "Russian", "A heavy, restless sadness, often with no clear cause." },
  { "почемучка", "pa-chee-MOOCH-ka", "Russian", "Someone, often a child, who asks \"why?\" all the time." },
  { "сонечко", "SO-nech-ko", "Ukrainian", "\"Little sun.\" A sweet name for someone you love." },
  { "dor", "dor", "Romanian", "A strong longing for a person or place you miss." },
  { "hiraeth", "HEER-eyeth", "Welsh", "Homesickness for a home you can't go back to." },
  { "cwtch", "kutch", "Welsh", "A hug that feels like a safe place." },
  { "craic", "crack", "Irish", "Fun, good talk and good company." },
  { "mahalo", "mah-HAH-lo", "Hawaiian", "Thank you, with gratitude and respect." },
  { "ohana", "oh-HAH-nah", "Hawaiian", "Family, including the people you choose." },
  { "aroha", "ah-ROH-hah", "Maori", "Love, kindness and compassion." },
  { "kia kaha", "kee-ah KAH-hah", "Maori", "Stay strong." },
  { "pole pole", "POH-leh POH-leh", "Swahili", "Slowly, slowly. Take it easy." },
  { "safari", "sah-FAH-ree", "Swahili", "A journey. English borrowed the word." },
  { "jugaad", "joo-GAAR", "Hindi", "A clever fix made from whatever you have." },
  { "tarab", "TAH-rahb", "Arabic", "Being carried away by the feeling of music." },
  { "habibi", "hah-BEE-bee", "Arabic", "My dear, my love. Said to a man. To a woman, habibti." },
  { "naches", "NAH-khes", "Yiddish", "Proud joy, most of all in your children." },
  { "firgun", "feer-GOON", "Hebrew", "Being truly happy about someone else's success." },
  { "yakamoz", "yah-kah-MOHZ", "Turkish", "The glow of light on the sea at night." },
  { "kolay gelsin", "ko-LYE gel-SEEN", "Turkish", "\"May it come easy.\" Said to someone who is working." },
  { "ջան", "jahn", "Armenian", "Dear. Added after a name to show love." },
  { "შემომეჭამა", "shemomechama", "Georgian", "\"I accidentally ate the whole thing.\"" },
  { "mångata", "MOH-ngah-tah", "Swedish", "The path of light the Moon makes on water." },
  { "侘寂", "wabi-sabi", "Japanese", "Finding beauty in things that are old, simple or imperfect." },
  { "木枯らし", "kogarashi", "Japanese", "The cold wind that tells you winter is coming." },
  { "friolero", "free-oh-LEH-ro", "Spanish", "Someone who is always cold." },
  { "madrugada", "mah-droo-GAH-dah", "Spanish", "The hours between midnight and sunrise." },
  { "estrenar", "es-treh-NAR", "Spanish", "To wear or use something for the very first time." },
  { "cafuné", "kah-foo-NEH", "Portuguese", "Gently running your fingers through someone's hair." },
  { "Ohrwurm", "OR-voorm", "German", "\"Ear worm.\" A song stuck in your head." },
  { "Waldeinsamkeit", "VALT-ine-zahm-kite", "German", "The feeling of being alone in the woods." },
  { "culaccino", "koo-lah-CHEE-no", "Italian", "The mark a cold glass leaves on the table." },
  { "magari", "mah-GAH-ree", "Italian", "Maybe, or \"if only!\"" },
  { "gigil", "GHEE-gil", "Tagalog", "The urge to squeeze something because it's so cute." },
  { "kilig", "KEE-lig", "Tagalog", "The butterflies you get from something romantic." },
  { "bayanihan", "bah-yah-NEE-hahn", "Tagalog", "Neighbors coming together to help someone out." },
  { "jayus", "JAH-yoos", "Indonesian", "A joke so bad that you have to laugh." },
  { "fika", "FEE-kah", "Swedish", "A coffee break with something sweet and a friend." },
  { "koselig", "KOOS-uh-lee", "Norwegian", "Cozy and warm, like candles on a winter night." },
  { "dugnad", "DOOG-nahd", "Norwegian", "Volunteer work a community does together." },
  { "gluggaveður", "GLOO-gah-veh-thur", "Icelandic", "Window weather: lovely to look at, not to be out in." },
  { "þetta reddast", "THET-tah RED-dast", "Icelandic", "It will all work out in the end." },
  { "vybafnout", "VEE-bahf-noht", "Czech", "To jump out and shout \"boo!\"" },
  { "φιλότιμο", "fee-LOH-tee-mo", "Greek", "A sense of honor that makes you do right by others." },
  { "ayni", "EYE-nee", "Quechua", "Today for you, tomorrow for me. Helping each other in turn." },
  { "tartle", "TAR-tul", "Scots", "To freeze because you forgot someone's name." },
  { "seny", "seh-NY", "Catalan", "Calm good sense." },
  { "krokodili", "kro-ko-DEE-lee", "Esperanto", "To speak your own language when everyone should be using Esperanto." },
}

-- where each language comes from
local from = {
  Arabic = "Arabian Peninsula",
  Armenian = "Armenia",
  Catalan = "Catalonia, Spain",
  Chinese = "China",
  Czech = "Czechia",
  Danish = "Denmark",
  Dutch = "Netherlands",
  Esperanto = "invented in Poland, 1887",
  Finnish = "Finland",
  French = "France",
  Georgian = "Georgia",
  German = "Germany",
  Greek = "Greece",
  Hawaiian = "Hawaii, USA",
  Hebrew = "Israel",
  Hindi = "India",
  Icelandic = "Iceland",
  Indonesian = "Indonesia",
  Irish = "Ireland",
  Italian = "Italy",
  Japanese = "Japan",
  Korean = "Korea",
  Maori = "New Zealand",
  Norwegian = "Norway",
  Portuguese = "Portugal",
  Quechua = "Peru",
  Romanian = "Romania",
  Russian = "Russia",
  Scots = "Scotland",
  Spanish = "Spain",
  Swahili = "Kenya and Tanzania",
  Swedish = "Sweden",
  Tagalog = "Philippines",
  Turkish = "Turkey",
  Ukrainian = "Ukraine",
  Welsh = "Wales",
  Yiddish = "Germany, then Eastern Europe",
  Zulu = "South Africa",
}

local today = day()                       -- nil until Wi-Fi sets the clock
local i = today and (today * 29) % #words + 1 or rnd(#words)
local first, t, spin = i, 0, 0

function update(dt)
  t = t + dt
  if spin > 0 then
    spin = spin - dt
    i = rnd(#words)
    beep(300 + rnd(900), 12)
    if spin <= 0 then t = 0; beep(1320, 90) end
  elseif btn("ok") or btn("right") or btn("left") or btn("down") then spin = 0.5
  elseif btn("up") and i ~= first then i = first; t = 0; beep(800, 40) end
  if btn("back") then exit() end
end

local function globe(x, y, r)
  circle(x, y, r, 0x1D4E89)
  for k = 0, 5 do                          -- turning lines
    local a = (t * 0.6 + k / 6 * math.pi) % math.pi
    local w = math.cos(a) * r
    local px, py
    for s = -6, 6 do
      local yy = s / 6 * r
      local xx = w * math.sqrt(1 - (s / 6) ^ 2)
      if px then line(x + px, y + py, x + xx, y + yy, 0x5FB6FF) end
      px, py = xx, yy
    end
  end
  line(x - r, y, x + r, y, 0x5FB6FF)
end

function draw()
  local w = words[i]
  cls(0x140C04)
  rect(0, 0, W, 34, 0xFFB84D)
  text((today and i == first) and "WORD OF THE DAY" or "WORLD WORD", 14, 7, 0x140C04, 1)
  text(w[3], W - 14, 7, 0x140C04, 1, 2)
  globe(424, 92, 40)
  local size = textw(w[1], 3) < 340 and 3 or 2
  text(w[1], 24, 58 + (3 - size) * 8, 0xFFFFFF, size)
  text("say:  " .. w[2], 26, 108, 0xFFB84D, 1)
  text("from: " .. from[w[3]], 26, 127, 0x7FCBFF, 1)
  rect(24, 147, W - 48, 2, 0x5A3E14)
  wrap(w[4], 24, 156, W - 48, 0xFFE9C4, 2, spin > 0 and 0 or (t * 40) // 1)
  text("BTN1 another word   UP first word   BTN2 back", W // 2, H - 26, 0x9A7B4A, 1, 1)
end
