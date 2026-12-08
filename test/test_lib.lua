-- lib/look.lua: the sizes as data.
local T = require("test.t")
local look = require("lib.look")

return {
  ["each density is smaller than the client's standard sizes"] = function()
    for _, d in ipairs({ "Compact", "Dense" }) do
      local m = look.metrics(d)
      assert(m.text < 16 and m.title < 18 and m.small < 14.5 and m.pad < 1 and m.rows < 1, d)
      assert(m.small < m.text and m.text < m.title, d)
    end
    assert(look.metrics("Dense").text < look.metrics("Compact").text)
  end,

  ["an unknown density is Compact"] = function()
    T.equal(look.metrics("Roomy"), look.metrics("Compact"))
    T.equal(look.metrics(nil), look.metrics("Compact"))
  end,

  ["a metric the client does not have is left out"] = function()
    local m = look.metrics("Compact", { text = {}, title = {}, small = {}, pad = {} })
    T.equal(m, { text = 14, title = 15.5, small = 12.5, pad = 0.65 })
  end,

  ["every value is inside the client's range for it"] = function()
    local range = { text = { 8, 40 }, title = { 8, 48 }, small = { 6, 36 }, pad = { 0, 3 }, rows = { 0.6, 2 } }
    for _, d in ipairs({ "Compact", "Dense" }) do
      for name, v in pairs(look.metrics(d)) do
        assert(v >= range[name][1] and v <= range[name][2], d .. " " .. name)
      end
    end
  end,
}
