-- init.lua run against stand-ins for the client's API (in its own environment).
local T = require("test.t")

local function client(opts)
  opts = opts or {}
  local c = { density = opts.density or "Compact", metrics = {}, warnings = {}, resets = 0 }
  local handlers = {}
  local known = { text = {}, title = {}, small = {}, pad = {} }
  if not opts.no_rows then known.rows = {} end
  local skin = {
    reset = function()
      c.resets = c.resets + 1
      c.metrics = {}
    end,
    list = function() return { metrics = known } end,
  }
  if not opts.old then
    skin.metric = function(name, v)
      assert(known[name], "no metric " .. name)
      c.metrics[name] = v
    end
  end
  local env = setmetatable({
    ui = { skin = skin },
    settings = { get = function(key)
      assert(key == "density", "no setting " .. key)
      return c.density
    end },
    events = { on = function(name, fn) handlers[name] = fn end },
    log = { warn = function(text) c.warnings[#c.warnings + 1] = text end },
  }, { __index = _G })
  assert(loadfile("init.lua", "t", env))()
  c.fire = function(name, ...) if handlers[name] then handlers[name](...) end end
  return c
end

return {
  ["at load the sizes are set"] = function()
    T.equal(client().metrics, { text = 14, title = 15.5, small = 12.5, pad = 0.65, rows = 0.85 })
  end,

  ["a client without the rows metric takes the others"] = function()
    T.equal(client({ no_rows = true }).metrics, { text = 14, title = 15.5, small = 12.5, pad = 0.65 })
  end,

  ["a changed density sets the sizes again"] = function()
    local c = client()
    c.density = "Dense"
    c.fire("settings_changed", "density", "Dense")
    T.equal(c.metrics.text, 13)
    T.equal(c.resets, 2)
  end,

  ["a client without ui.skin.metric changes nothing and says so"] = function()
    local c = client({ old = true })
    T.equal(c.resets, 0)
    T.equal(#c.warnings, 1)
  end,
}
