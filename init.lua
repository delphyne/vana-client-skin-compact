-- Compact Skin: smaller text, tighter rows and less padding in the modern interface, set through ui.skin while the
-- mod is loaded. Unloading the mod gives the client's own sizes back.
local look = require("lib.look")

local function apply()
  ui.skin.reset()
  for name, value in pairs(look.metrics(settings.get("density"), ui.skin.list().metrics)) do
    ui.skin.metric(name, value)
  end
end

if ui.skin and ui.skin.metric then
  apply()
  events.on("settings_changed", apply)
else
  log.warn("Compact Skin needs a client with ui.skin.metric; this one has none, so nothing is changed.")
end
