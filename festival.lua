local dir = mp.command_native({"expand-path", "~~/festivals"})

local festivals = {
  {"01-13", "01-16", "pongal.png"},        -- Pongal / Makar Sankranti
  {"01-25", "01-26", "republic.png"},      -- Republic Day
  {"03-05", "03-06", "shivaratri.png"},    -- Maha Shivaratri
  {"03-09", "03-11", "eid.png"},           -- Eid al-Fitr (moon sighting)
  {"03-21", "03-23", "holi.png"},          -- Holi
  {"04-06", "04-07", "ugadi.png"},         -- Ugadi
  {"04-13", "04-14", "newyear.png"},       -- Tamil New Year / Vishu / Baisakhi
  {"04-15", "04-15", "ramnavami.png"},     -- Ram Navami
  {"08-14", "08-15", "independence.png"},  -- Independence Day
  {"08-16", "08-17", "rakhi.png"},         -- Raksha Bandhan
  {"08-24", "08-25", "janmashtami.png"},   -- Krishna Janmashtami
  {"09-03", "09-05", "ganesh.png"},        -- Ganesh Chaturthi
  {"09-10", "09-12", "onam.png"},          -- Onam
  {"09-30", "10-08", "navratri.png"},      -- Navratri
  {"10-09", "10-10", "dussehra.png"},      -- Dussehra
  {"10-27", "10-31", "diwali.png"},        -- Diwali
  {"12-10", "12-29", "christmas.png"},     -- 12-10 for testing; use 12-20 later
}

local function today_image()
  local d = os.date("%m-%d")
  for _, f in ipairs(festivals) do
    if d >= f[1] and d <= f[2] then return dir .. "/" .. f[3] end
  end
end

-- Hint text on the opening screen
local hint = mp.create_osd_overlay("ass-events")
hint.res_x, hint.res_y = 1280, 720
hint.data = "{\\an2\\pos(640,650)\\fs32\\bord2\\1c&HFFFFFF&\\3c&H000000&}Drop files or URLs to play here"

local loading_idle = false

-- Opening screen: festival logo
mp.observe_property("idle-active", "bool", function(_, idle)
  local img = today_image()
  if idle and img then
    loading_idle = true
    mp.commandv("loadfile", img, "replace", "-1",
      "video-zoom=-2,image-display-duration=inf")
  end
end)

mp.register_event("file-loaded", function()
  if loading_idle then
    loading_idle = false
    hint:update()          -- show text on the logo screen
  else
    hint:remove()          -- real video: hide text, no overlay
  end
end)
