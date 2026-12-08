# SabiJump

A Windower 4 addon for Final Fantasy XI with one job: call Sabi out every time he uses **Super Jump**.

When the watched player uses Super Jump, SabiJump posts a random sarcastic line to party chat, for example:

> Sabi off to get some cigarettes, said he'll be back.
> Bro hit the jump like it owed him money.
> Real men hold hate. Sabi holds a frequent flyer card.

It never uses the same line twice in a row and has a 30-second cooldown. Spirit Jump and Soul Jump are ignored.

## Install

1. Copy the `SabiJump` folder into `Windower/addons/`.
2. In game: `//lua load SabiJump`

## Commands

| Command | What it does |
|---|---|
| `//sj` | Show current settings |
| `//sj test` | Preview a random line (only you see it) |
| `//sj mode party\|echo\|say\|linkshell` | Where call-outs go (`echo` = only you) |
| `//sj target <name>` | Character to watch (default `Sabishii`) |
| `//sj nick <name>` | What the lines call him (default `Sabi`) |

Settings are saved to `data/settings.xml`. Add your own lines to the `lines` table in `SabiJump.lua`; `{n}` is replaced with the nickname.
