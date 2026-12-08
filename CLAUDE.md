# Working in this repo

- The repo root is the mod folder (`mod.toml`, `init.lua`, `lib/`). `make install` links it into the client's mods
  folder as `skin-compact`, so an edit is live after `/lua reload skin-compact` in game; tell the user when one is
  needed.
- `make check` before handing over: Lua syntax and stray globals on every Lua file, `tools/check.py` on `mod.toml`,
  then the tests. The host's Lua may be 5.5; the client runs 5.4: avoid 5.5-only syntax.
- The sizes are data in `lib/look.lua` (Lua's own names only), tested in `test/test_lib.lua`; `init.lua` is the glue
  to the client's API, and `test/test_init.lua` runs it against stand-ins. A value outside the client's range for
  its metric is an error in the client: the ranges are in `../vana-client/docs/modding/reference/ui.skin.md`, and a
  test holds the values to them.
- The calls this mod needs are not upstream yet (README, "What it needs"); the workspace handoff
  `../vana-client-workspace/handoffs/2026-11-27-modern-ui-skin.md` tracks the branches.
- `make shot` is how a change is looked at without the game. Nothing here has been seen in a running client yet.
- The sibling skins (`../vana-client-skin-mobile`, `../vana-client-skin-vanadiel`) share this layout: keep the
  Makefile, `tools/check.py`, `tools/check-globals.sh` and `test/run.lua` in step.
