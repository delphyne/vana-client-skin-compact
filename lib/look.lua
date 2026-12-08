-- The skin's sizes as plain data: no client API here, so the tests read it under plain Lua.
--
-- The client's standard sizes are 16 points for body text, 18 for titles and 14.5 for small print, with rows and
-- padding at 1. A skin changes nothing else: colours, frames and art stay the client's.
local look = {}

local DENSITY = {
  Compact = { text = 14, title = 15.5, small = 12.5, pad = 0.65, rows = 0.85 },
  Dense = { text = 13, title = 14.5, small = 12, pad = 0.5, rows = 0.75 },
}

-- The metrics for a Density setting (an unknown one is Compact). `known` is the set of metric names the client
-- has (ui.skin.list().metrics): one it does not know is left out, so an older client takes what it can.
function look.metrics(density, known)
  local out = {}
  for name, value in pairs(DENSITY[density] or DENSITY.Compact) do
    if not known or known[name] then out[name] = value end
  end
  return out
end

return look
