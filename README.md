# 🍺 PixelPub

**A living pixel mural on Gno.land, painted one transaction at a time.**

PixelPub is a shared 32×32 canvas stored entirely in a Gno realm. Anyone can paint pixels, and every pixel remembers who painted it. Painters compete for space on the wall, climb a live leaderboard, unlock badges and raise "toasts" at the bar. Each season has a theme. When a season closes, the finished mural is archived on-chain forever and the painter holding the most pixels is crowned Season Champion 👑.

It runs in two places:

- **Inside gnoweb**, with no extra software: a full-color SVG mural, zoomable zones, click-a-pixel paint forms, leaderboard, bar chatter, live feed and season archive, all rendered by the realm's `Render()`.
- **In a polished web app** (`frontend/index.html`): drag to paint up to 64 pixels, sign **one** transaction with Adena, and watch the wall update live.

| | |
|---|---|
| **Live realm (testnet)** | https://onyx.testnets.gno.land/r/g1cyfg3df96qdu6rhqm9gxwy830aggqvqhkn5pev/pixelpub |
| **Realm path** | `gno.land/r/g1cyfg3df96qdu6rhqm9gxwy830aggqvqhkn5pev/pixelpub` |
| **Network** | Onyx testnet (`onyx-1`) |
| **Web app** | _add your hosted link here_ |
| **Demo video** | _add your video link here_ |

![PixelPub web app](docs/screenshots/web-app.png)

## Why it's fun

- 🎨 **Every stroke is a transaction.** Pixels, owners and paint counts all live in realm state.
- 🏰 **Territory game.** Painting over someone's pixel takes it. The leaderboard ranks painters by the pixels they hold right now.
- 🏅 **8 badges:** First Stroke, Apprentice, Muralist, Old Master, Landlord, Full Palette, Regular, Season Champion.
- 🍻 **The bar.** Short public messages (toasts) with Markdown-safe sanitizing.
- 🗓️ **Seasons.** Themed rounds. Finished murals are archived on-chain with their stats and champion.
- 🏷️ **Nicknames.** Unique names, case-insensitive.
- 🔌 **Composable.** Other realms can import PixelPub and read the canvas, pixels, leaderboard and feed.

## Screenshots

| gnoweb realm page | Zoom zone (click a pixel to paint) | Painter profile + badges |
|---|---|---|
| ![](docs/screenshots/gnoweb-realm.png) | ![](docs/screenshots/zoom-page.png) | ![](docs/screenshots/painter-page.png) |

## How to use it

### In gnoweb (no setup)
1. Open the realm page and connect Adena when gnoweb asks you to sign.
2. Use the **Paint** form (x, y, color), or open a zone and click any pixel to get a pre-filled form.
3. Raise a toast with the **Toast** form, or pick a nickname with `SetName`.

### In the web app
1. Open the web app and click **Connect Adena** (make sure Adena is on the Onyx testnet).
2. Pick a color (keys `1`–`9`), then click or drag on the canvas. Up to 64 pixels can be queued.
3. Click **✨ Paint on-chain** and sign once. Your pixels flash in on the wall.
4. Use **🔍 Inspect** to see who painted any pixel.

### With gnokey
```sh
gnokey maketx call -pkgpath "gno.land/r/g1cyfg3df96qdu6rhqm9gxwy830aggqvqhkn5pev/pixelpub" -func "Paint" \
  -args 10 -args 12 -args 2 \
  -gas-fee 1000000ugnot -gas-wanted 50000000 -broadcast \
  -chainid onyx-1 -remote https://rpc.onyx.testnets.gno.land:443 mykey
```

**Palette:** `0` white · `1` black · `2` red · `3` orange · `4` yellow · `5` green · `6` blue · `7` purple · `8` brown

## Realm API

### Transactions (crossing functions)
| Function | What it does |
|---|---|
| `Paint(x, y, color int)` | Paint one pixel. Fails if nothing would change. |
| `PaintMany(pixels string)` | Paint up to 64 pixels: `"x,y,color;x,y,color"`. |
| `Toast(message string)` | Post a message at the bar (max 140 characters, sanitized). |
| `SetName(name string)` | Pick a unique nickname (3–20 characters: letters, numbers, `_`, `-`). |
| `NewSeason(theme string)` | Admin: archive the mural, crown the champion, open a fresh canvas. |
| `SetTheme(theme string)` | Admin: change the current season's theme. |

Every transaction emits an event (`PixelPainted`, `PixelsPainted`, `Toast`, `NameSet`, `SeasonOpened`, `ThemeSet`) for indexers.

### Read-only data (free `vm/qeval` queries, importable by other realms)
| Function | Returns |
|---|---|
| `CanvasData()` | 1024 digits, one color per pixel, row by row |
| `PixelAt(x, y)` | color, or -1 if outside the canvas |
| `PixelInfo(x, y)` | `color\|owner\|ownerName\|timesPainted` |
| `InfoData()` | `season\|theme\|actions\|totalPaints\|seasonPaints\|painters\|toasts\|width\|height` |
| `LeaderData(n)` | top n: `address\|name\|pixels\|seasonPaints\|totalPaints\|badges` per line |
| `FeedData(n)` / `ToastData(n)` | newest first: `seq\|address\|name\|kind\|text` per line |
| `PainterData(addr)` | `address\|name\|pixels\|seasonPaints\|total\|toasts\|crowns\|rank\|badges` |
| `SeasonCount()` / `SeasonData(n)` | archived seasons with canvas, stats and champion |

### gnoweb pages
`:` (home) · `:zoom/X/Y` · `:pixel/X/Y` · `:painter/ADDRESS` · `:leaderboard` · `:seasons` · `:season/N`

## Design notes

- **Gas-aware storage.** The canvas is stored as 32 separate row objects, so painting a pixel rewrites one small row, not the whole wall. A 64-pixel batch uses about 29M gas, a single pixel about 6M.
- **Cheap rendering.** The mural is drawn as a URL-encoded SVG with same-color runs merged into one rectangle. The leaderboard uses a top-N selection instead of a full sort. A worst-case home page (fully random canvas, 350 painters) renders in about 133M gas, far below the 3B query limit.
- **Safe user text.** Toasts and themes strip link, image, HTML and table characters, collapse whitespace and cap the length.
- **Honest metrics.** A paint that changes nothing is rejected, so transaction counts reflect real activity.
- **Tested.** 14 tests cover painting, ownership transfer, batch parsing, sanitizing, names, seasons, ranking, badges, the data API, every Render page, and the crossing entry points.

## Project layout
```
realm/            Gno realm (deploy this folder)
  pixelpub.gno    state + game logic
  actions.gno     public transactions (crossing functions + events)
  api.gno         read-only data API
  render.gno      gnoweb interface (SVG mural, forms, tables)
  config.gno      admin address + realm link
  pixelpub_test.gno
frontend/
  index.html      web app (no build step, Adena wallet)
scripts/          setup helpers that insert your address
docs/screenshots/
```

## Run the tests
```sh
cd realm
gno test -v .
```

## Roadmap
- Season NFTs: mint each finished mural as a GRC721 to its champion.
- Timelapse replay of every season.
- A bigger 64×64 canvas with paging.
- Guilds that share territory.
- An AI painting agent built with gnomcp.

## License
MIT
