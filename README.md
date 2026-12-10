# Compact Skin for vana-client

> **Needs the fork: this mod does not work with upstream vana-client.** It uses skin calls that [lenonk/vana-client](https://github.com/lenonk/vana-client)
> does not have yet. They are in the fork [delphyne/vana-client](https://github.com/delphyne/vana-client), on its `integration` branch. On an upstream client the mod
> loads, writes one warning to the client's log and changes nothing. See "What it needs".

Makes [vana-client](https://github.com/lenonk/vana-client)'s modern interface take less of the screen: smaller
text, tighter list rows and less room between a window's frame and its contents. Colours, frames and art stay the
client's. It is a skin and nothing else: unloading it gives the client's own sizes back, and it reads nothing from
the game and sends nothing.

| | Body text | Titles | Small print | Padding | Rows |
| --- | --- | --- | --- | --- | --- |
| The client's own | 16 | 18 | 14.5 | 1 | 1 |
| Compact | 14 | 15.5 | 12.5 | 0.65 | 0.85 |
| Dense | 13 | 14.5 | 12 | 0.5 | 0.75 |

The player's Interface Size (Settings > Interface) still scales everything; this changes the sizes inside the
interface. Windows written for the standard sizes keep their widths, so some stay wider than their contents need.

## What it needs

`ui.skin.metric`, which upstream vana-client does not have yet. It is on branches of the fork
`delphyne/vana-client`: `modern-skin-metrics` (text sizes and padding) and `modern-skin-touch-metrics` (rows). On a
client with the first and not the second the rows keep their height; on a client with neither the mod changes
nothing and writes one warning to the client's log.

## Installing

`make install` links this folder into the client's mods folder as `skin-compact`. Then, in the client: Config >
Settings > Mods, switch on Compact Skin and allow its one permission (`ui.native`, which is what lets a mod change
the interface's look). `make uninstall` removes the link.

## Settings

Density: Compact (the default) or Dense. A change takes effect at once.

## Not seen

Nothing here has been seen in a running client; the sizes were looked at in `modern-shot` pictures only
(`make shot`, which needs a vana-client built from a branch with `modern-shot --skin`).

## Licence

BSD 3-clause; see `LICENSE`.
