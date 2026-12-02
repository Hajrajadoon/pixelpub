<div align="center">

<img src="./assets/logo.svg" alt="PixelPub logo" width="460" />

<br />

### One wall. Every pixel on-chain. Paint your mark.

**A living, multiplayer pixel mural on Gno.land: every stroke is a transaction, every pixel remembers its painter, and every finished season is archived on-chain forever.**

<br />

[![Live App](https://img.shields.io/badge/Live%20App-GitHub%20Pages-f5a524?style=for-the-badge&logo=github&logoColor=black)](https://hajrajadoon.github.io/pixelpub/)
[![Live Realm](https://img.shields.io/badge/Live%20Realm-Onyx%20testnet-30A46C?style=for-the-badge)](https://onyx.testnets.gno.land/r/g1cyfg3df96qdu6rhqm9gxwy830aggqvqhkn5pev/pixelpub)
![Gno](https://img.shields.io/badge/Built%20with-Gno-1F1A17?style=for-the-badge)
![Wallet](https://img.shields.io/badge/Wallet-Adena-0090FF?style=for-the-badge)
![Tests](https://img.shields.io/badge/tests-14%20passing-2ea44f?style=for-the-badge)
![Build](https://img.shields.io/badge/build%20step-none-8a94a7?style=for-the-badge)
![License](https://img.shields.io/badge/license-MIT-blue?style=for-the-badge)

<br />

**[Live App](https://hajrajadoon.github.io/pixelpub/)** · **[Live Realm](https://onyx.testnets.gno.land/r/g1cyfg3df96qdu6rhqm9gxwy830aggqvqhkn5pev/pixelpub)** · **[Proof On-Chain](#proof-on-chain)** · **[Getting Started](#getting-started)**

<br />

> Built for the **Gnome Tavern** builder program on Gno.land · Category: **dApp / Realm (game + social)**

</div>

---

## Table of Contents

- [Overview](#overview)
- [Live Deployment](#live-deployment)
- [Proof On-Chain](#proof-on-chain)
- [The Problem and Our Solution](#the-problem-and-our-solution)
- [Key Features](#key-features)
- [How PixelPub Works](#how-pixelpub-works)
- [System Architecture](#system-architecture)
- [Workflow Diagrams](#workflow-diagrams)
  - [Paint Transaction Lifecycle](#paint-transaction-lifecycle)
  - [Pixel Ownership Logic](#pixel-ownership-logic)
  - [Season Lifecycle](#season-lifecycle)
- [Game Rules and Math](#game-rules-and-math)
- [Realm API](#realm-api)
- [gnoweb Pages](#gnoweb-pages)
- [Tech Stack](#tech-stack)
- [Project Structure](#project-structure)
- [Getting Started](#getting-started)
  - [Prerequisites](#prerequisites)
  - [Test and Deploy](#test-and-deploy)
  - [Run the Web App](#run-the-web-app)
  - [Admin: Seasons](#admin-seasons)
- [Using the App](#using-the-app)
- [Design Decisions and Gas](#design-decisions-and-gas)
- [Security](#security)
- [Limitations](#limitations)
- [Live Snapshot](#live-snapshot)
- [Roadmap](#roadmap)
- [Contributing](#contributing)
- [License](#license)
- [Author](#author)

---

## Overview

Most blockchain demos store a number. **PixelPub stores a picture, and a community.**

PixelPub is a shared **32×32 canvas** that lives entirely inside a Gno realm. Anyone with a wallet can paint pixels, and each pixel keeps its **color, its painter and how often it was painted**. Painting over someone else's pixel takes it from them, so the wall becomes a friendly **territory game**. Painters climb a live leaderboard, unlock **8 badges**, pick unique nicknames and raise **toasts** (short public messages) at the bar.

Every few weeks a new **season** opens with a theme. When it closes, the finished mural is **archived on-chain forever**, the painter holding the most pixels is crowned **👑 Season Champion**, and a fresh canvas begins.

It runs in **two places**:

1. **Inside gnoweb**, with zero setup: the realm's `Render()` draws a full-color SVG mural, zoomable zones, click-a-pixel paint forms, leaderboard, live feed and season archive.
2. **A polished web app**: drag to paint up to 64 pixels, sign **one** Adena transaction, and watch the wall update live.

> *Pull up a stool, grab a brush, and leave your mark on the wall.* 🍺

<div align="center">
<img src="docs/screenshots/season1-mural.png" alt="PixelPub Season 1 mural" width="320" />
<br /><sub>The Season 1 mural, painted on the Onyx testnet in 7 PaintMany transactions (446 pixels)</sub>
</div>

---

## Live Deployment

| Component | Platform | URL |
|---|---|---|
| **Web app** | GitHub Pages | [hajrajadoon.github.io/pixelpub](https://hajrajadoon.github.io/pixelpub/) |
| **Realm (gnoweb)** | Gno.land Onyx testnet | [onyx.testnets.gno.land/r/g1cyfg3df96qdu6rhqm9gxwy830aggqvqhkn5pev/pixelpub](https://onyx.testnets.gno.land/r/g1cyfg3df96qdu6rhqm9gxwy830aggqvqhkn5pev/pixelpub) |
| **Realm source on-chain** | gnoweb "Source" tab | [View source](https://onyx.testnets.gno.land/r/g1cyfg3df96qdu6rhqm9gxwy830aggqvqhkn5pev/pixelpub$source) |
| **All realm functions** | gnoweb "Actions" | [View actions](https://onyx.testnets.gno.land/r/g1cyfg3df96qdu6rhqm9gxwy830aggqvqhkn5pev/pixelpub$help) |
| **Source code** | GitHub | [github.com/Hajrajadoon/pixelpub](https://github.com/Hajrajadoon/pixelpub) |

| | |
|---|---|
| **Realm path** | `gno.land/r/g1cyfg3df96qdu6rhqm9gxwy830aggqvqhkn5pev/pixelpub` |
| **Chain ID** | `onyx-1` |
| **RPC** | `https://rpc.onyx.testnets.gno.land:443` |
| **Demo video** | [Watch the demo on YouTube](https://youtu.be/RpaCHoUUMqo) |

![PixelPub web app](docs/screenshots/web-app.png)

---

## Proof On-Chain

Every feature was exercised with real transactions on the **Onyx testnet** (`onyx-1`):

| # | Action | Function | Gas used | Result | TX hash |
|:---:|---|---|---:|:---:|---|
| 1 | Deploy the realm | `addpkg` | 57,587,695 | ✅ OK | `yOAep81YDVetK/E8Ikrws90gIUr7JmQvRcixpaQXUbY=` |
| 2 | Paint one pixel (10, 12) red | `Paint` | 5,938,705 | ✅ OK | `+uUm/ZS28RiLuNAKi99J7BCIeioAiWhPIXN077QuDgA=` |
| 3 | Paint 6 pixels from the web app | `PaintMany` (Adena) | n/a | ✅ OK | `fdf6ed2a4d9172e056bc3d095e9de2e68bc4d26cd4e9db869af1ccd1075e900a` |
| 4 | Pick a nickname `@pubmaster` | `SetName` (Adena) | n/a | ✅ OK | see live feed #3 |
| 5 | Raise a toast | `Toast` (Adena) | n/a | ✅ OK | see live feed #4 |
| 6 | Mural batch 1 (64 px) | `PaintMany` | 33,389,223 | ✅ OK | `Tc0+9ezeyuZDzQrb0WMmD/+4oYwJDdfI9SG/YHxsrhk=` |
| 7 | Mural batch 2 (64 px) | `PaintMany` | 34,252,718 | ✅ OK | `h9pThcL8GgdmXZ7o3Y00c6Gx4UVF4IKkTjWgRtqEoRs=` |
| 8 | Mural batch 3 (64 px) | `PaintMany` | 31,440,972 | ✅ OK | `g7iZSiDoll+ROGfJ7DKs1qDzmBmV6rEfxRY9fi47AFM=` |
| 9 | Repeat an already-painted batch | `PaintMany` | 27,358,848 | ❌ rejected *by design* | *"nothing changed: those pixels already carry your paint"* |

Each paint emits an indexable event, for example:

```json
{"type":"PixelPainted","attrs":[{"key":"painter","value":"g1cyfg3df96qdu6rhqm9gxwy830aggqvqhkn5pev"},
 {"key":"x","value":"10"},{"key":"y","value":"12"},{"key":"color","value":"2"},{"key":"season","value":"1"}]}
```

Row 9 matters: PixelPub **refuses no-op transactions**, so transaction counts reflect real activity, not spam.

---

## The Problem and Our Solution

**The problem**

- Most smart-contract demos are **invisible**: a counter or a balance that nobody wants to look at or share.
- On-chain social apps rarely give users a **reason to come back** after the first click.
- Many dApps need a separate frontend just to be usable. The chain itself shows nothing.

**Our solution:** make the chain itself the canvas, make it competitive, and make it seasonal.

| Need | How PixelPub addresses it |
|---|---|
| Something people *want* to look at and share | A full-color mural rendered as SVG straight from realm state |
| A reason to come back | Territory leaderboard, 8 badges, themed seasons and champion crowns |
| Usable with zero setup | `Render()` + gnoweb `<gno-form>`: paint from the realm page itself |
| A great experience for regular users | Web app: drag to paint 64 pixels, sign once with Adena |
| Cheap transactions | Row-based storage: a paint rewrites one 32-pixel row, not the whole wall |
| Honest usage numbers | No-op paints are rejected, and every action emits an event |
| Composability | A read-only data API any other realm can import |
| A permanent record | Finished seasons are archived on-chain with their stats and champion |

---

## Key Features

- **🎨 On-chain canvas:** 32×32 pixels, 9 colors. Each pixel stores its color, owner and paint count.
- **🏰 Territory game:** painting over a pixel takes it, and the leaderboard ranks painters by pixels held *right now*.
- **🖌️ Batch painting:** `PaintMany` paints up to **64 pixels in one transaction**.
- **🏅 8 badges:** First Stroke, Apprentice, Muralist, Old Master, Landlord, Full Palette, Regular, Season Champion.
- **🍻 The bar:** toasts (140 characters) with Markdown-safe sanitizing.
- **🏷️ Nicknames:** unique and case-insensitive, shown everywhere instead of addresses.
- **🗓️ Seasons:** themed rounds. The archive keeps every finished mural, its stats and its champion.
- **🌐 gnoweb UI:** SVG mural, 4×4 zoom zones, click-a-pixel pre-filled paint forms, leaderboard, feed and profiles.
- **💻 Web app:** live canvas with flashes on new paint, brush/inspect/grid tools, keyboard shortcuts, profile card and season gallery.
- **🔌 Composable data API:** `CanvasData()`, `PixelInfo()`, `LeaderData()`, `FeedData()`, `SeasonData()` and more.
- **📡 Events:** `PixelPainted`, `PixelsPainted`, `Toast`, `NameSet`, `SeasonOpened` and `ThemeSet`, ready for indexers.
- **🧪 14 automated tests:** logic, ownership, parsing, sanitizing, seasons, ranking, badges, data API, every page, and crossing calls.
- **⚡ Zero build step:** the web app is a single `index.html`, and the realm is plain Gno.

---

## How PixelPub Works

| Step | Stage | Description |
|:---:|---|---|
| **01** | **Pick** | Choose a color and place pixels, in the web app or with a gnoweb form. |
| **02** | **Sign** | One Adena signature sends `Paint` or `PaintMany` to the realm. |
| **03** | **Store** | The realm validates every pixel, transfers ownership, updates stats and badges, and emits an event. |
| **04** | **Show** | gnoweb renders the new SVG mural, and the web app polls `vm/qeval` and flashes the changed pixels. |

```mermaid
flowchart LR
    A["Painter<br/>picks colors"] --> B["01 Pick<br/>web app or gnoweb form"]
    B --> C["02 Sign<br/>Adena wallet"]
    C --> D["03 Store<br/>pixelpub realm"]
    D --> E["04 Show<br/>SVG mural + live app"]
    E --> A

    style A fill:#2a1a3d,stroke:#8E4EC6,color:#fff
    style B fill:#1b1f2a,stroke:#f5a524,color:#fff
    style C fill:#0f1e4a,stroke:#0090FF,color:#fff
    style D fill:#0f3d2a,stroke:#30A46C,color:#fff
    style E fill:#3d0f14,stroke:#E5484D,color:#fff
```

---

## System Architecture

The realm is the single source of truth. The web app is static and talks straight to the chain: it reads through RPC `vm/qeval` and writes through Adena. There's no backend server and no database.

```mermaid
flowchart TB
    subgraph CHAIN["Gno.land Onyx testnet"]
        R["pixelpub realm<br/>state: rows, painters, feed, seasons"]
    end

    subgraph REALM["Realm files"]
        A["actions.gno<br/>Paint · PaintMany · Toast<br/>SetName · NewSeason · SetTheme"]
        L["pixelpub.gno<br/>game logic · ownership · badges"]
        API["api.gno<br/>read-only data API"]
        REN["render.gno<br/>SVG mural · forms · tables"]
    end

    subgraph CLIENTS["Clients"]
        WEB["Web app<br/>GitHub Pages"]
        GW["gnoweb<br/>realm page"]
        CLI["gnokey CLI"]
        OTHER["Other realms<br/>import the data API"]
    end

    A --> L
    L --> R
    API --> R
    REN --> R
    WEB -- "Adena DoContract" --> A
    WEB -- "RPC vm/qeval" --> API
    GW -- "Render(path)" --> REN
    GW -- "gno-form exec" --> A
    CLI -- "maketx call" --> A
    OTHER -- "import" --> API

    style CHAIN fill:#0f3d2a,stroke:#30A46C,color:#fff
    style REALM fill:#1b1f2a,stroke:#f5a524,color:#fff
    style CLIENTS fill:#0f1e4a,stroke:#0090FF,color:#fff
```

### Components

| Component | Responsibility |
|---|---|
| **`realm/actions.gno`** | Public crossing functions (`func X(cur realm, ...)`), caller detection with `cur.Previous().Address()`, and events with `chain.Emit` |
| **`realm/pixelpub.gno`** | State and rules: rows, ownership transfer, batch parsing, sanitizing, names, seasons, top-N ranking, badges |
| **`realm/api.gno`** | Read-only, pipe-separated data for web clients and other realms |
| **`realm/render.gno`** | gnoweb UI: URL-encoded SVG mural, `<gno-form>` paint/toast forms, zone tables, profiles, archive |
| **`realm/pixelpub_test.gno`** | 14 tests, including crossing-call tests with `testing.SetRealm` |
| **`frontend/index.html`** | Single-file web app: canvas, tools, Adena integration, live polling, preview mode |
| **`docs/index.html`** | The same app, served by GitHub Pages |
| **`scripts/`** | Setup helpers (insert your address) and the Season 1 mural painter |

---

## Workflow Diagrams

### Paint Transaction Lifecycle

What happens when someone paints from the web app.

```mermaid
sequenceDiagram
    autonumber
    actor U as Painter
    participant APP as Web app
    participant AD as Adena wallet
    participant R as pixelpub realm
    participant RPC as Onyx RPC

    U->>APP: drag pixels with a color
    APP->>APP: queue up to 64 pixels
    U->>APP: click Paint on-chain
    APP->>AD: DoContract PaintMany with the pixel list
    AD->>U: approve?
    U-->>AD: approve
    AD->>R: signed MsgCall
    R->>R: validate, transfer ownership, update stats
    R-->>AD: OK + PixelsPainted event
    AD-->>APP: success
    loop every 6 seconds
        APP->>RPC: vm/qeval CanvasData, InfoData, LeaderData
        RPC-->>APP: fresh state
    end
    APP-->>U: changed pixels flash on the wall
```

### Pixel Ownership Logic

How each pixel is judged inside `paintPixel`.

```mermaid
flowchart TD
    A["Paint x, y, color"] --> B{"x, y within 0-31 and color 0-8?"}
    B -- "No" --> X["Reject: out of bounds or bad color"]
    B -- "Yes" --> C{"Same owner and same color already?"}
    C -- "Yes" --> N["No change: skipped<br/>a batch of only no-ops is rejected"]
    C -- "No" --> D{"Owned by someone else?"}
    D -- "Yes" --> E["Previous owner loses 1 pixel"]
    D -- "No" --> F["Pixel claimed"]
    E --> G["Painter gains 1 pixel"]
    F --> G
    G --> H["Update color, owner, paint count,<br/>stats and color mask for badges"]

    style X fill:#3d0f14,stroke:#E5484D,color:#fff
    style N fill:#3d2a0f,stroke:#f5a524,color:#fff
    style H fill:#0f3d2a,stroke:#30A46C,color:#fff
```

### Season Lifecycle

```mermaid
stateDiagram-v2
    [*] --> Open: Season N opens with a theme
    Open --> Open: Paint / PaintMany / Toast / SetName
    Open --> Open: SetTheme (admin)
    Open --> Archived: NewSeason (admin)
    Archived --> Crowned: top painter gets a crown
    Crowned --> Reset: canvas cleared, season stats reset
    Reset --> Open: Season N+1
    note right of Archived
        canvas, strokes, painters
        and champion stored forever
    end note
```

---

## Game Rules and Math

**Ownership.** When painter `P` paints pixel `(x, y)` with color `c`:

```
if owner(x,y) == P and color(x,y) == c   →  no change (skipped)
if owner(x,y) == Q, Q ≠ P                →  owned(Q) −= 1, owned(P) += 1
if owner(x,y) == ∅                       →  owned(P) += 1
always (when changed)                    →  color = c, owner = P, count(x,y) += 1, strokes(P) += 1
```

**Leaderboard order:**

```
rank by:  pixels owned now  ↓,  then strokes this season  ↓,  then strokes all-time  ↓
```

**Wall share** shown on profiles:

```
share = owned(P) / (32 × 32) × 100%
```

**Badges:**

| Badge | Rule |
|---|---|
| 🎨 First Stroke | strokes ≥ 1 |
| 🖌️ Apprentice | strokes ≥ 25 |
| 🧑‍🎨 Muralist | strokes ≥ 100 |
| 🏛️ Old Master | strokes ≥ 500 |
| 🏰 Landlord | pixels held at once ≥ 64 |
| 🌈 Full Palette | all 9 colors used (color bitmask = `0b111111111`) |
| 🍻 Regular | toasts ≥ 5 |
| 👑 Season Champion | held the most pixels when a season closed |

**Palette:** `0` ⬜ white · `1` ⬛ black · `2` 🟥 red · `3` 🟧 orange · `4` 🟨 yellow · `5` 🟩 green · `6` 🟦 blue · `7` 🟪 purple · `8` 🟫 brown

---

## Realm API

### Transactions (crossing functions)

| Function | What it does | Example |
|---|---|---|
| `Paint(x, y, color int)` | Paint one pixel | `Paint(10, 12, 2)` |
| `PaintMany(pixels string)` | Up to 64 pixels: `"x,y,c;x,y,c"` | `PaintMany("0,0,2;1,0,2;2,0,4")` |
| `Toast(message string)` | Message at the bar (max 140, sanitized) | `Toast("cheers!")` |
| `SetName(name string)` | Unique nickname (3–20 characters: `A-Z a-z 0-9 _ -`) | `SetName("pubmaster")` |
| `NewSeason(theme string)` | **Admin:** archive, crown, reset | `NewSeason("Gnomes at the bar")` |
| `SetTheme(theme string)` | **Admin:** change the current theme | `SetTheme("Night sky")` |

### Read-only data (free `vm/qeval` queries, importable by other realms)

| Function | Returns |
|---|---|
| `CanvasData()` | 1024 digits (row by row), one color per pixel |
| `PixelAt(x, y)` | color, or `-1` if outside the canvas |
| `PixelInfo(x, y)` | `color\|owner\|ownerName\|timesPainted` |
| `InfoData()` | `season\|theme\|actions\|totalPaints\|seasonPaints\|painters\|toasts\|width\|height` |
| `LeaderData(n)` | top n, one per line: `address\|name\|pixels\|seasonPaints\|totalPaints\|badges` |
| `FeedData(n)` · `ToastData(n)` | newest first: `seq\|address\|name\|kind\|text` |
| `PainterData(addr)` | `address\|name\|pixels\|seasonPaints\|total\|toasts\|crowns\|rank\|badges` |
| `SeasonCount()` · `SeasonData(n)` | archived seasons with canvas, stats and champion |

**Use it from another realm:**

```go
import "gno.land/r/g1cyfg3df96qdu6rhqm9gxwy830aggqvqhkn5pev/pixelpub"

func Render(_ string) string {
    return "Live PixelPub wall: " + pixelpub.CanvasData()[:32] + "…"
}
```

**Query it from the command line:**

```bash
gnokey query vm/qeval --data 'gno.land/r/g1cyfg3df96qdu6rhqm9gxwy830aggqvqhkn5pev/pixelpub.InfoData()' \
  -remote https://rpc.onyx.testnets.gno.land:443
```

---

## gnoweb Pages

| Path | Page |
|---|---|
| `:` | Home: SVG mural, paint form, zones, leaderboard, bar, feed, archive |
| `:zoom/X/Y` | 8×8 zone (X, Y from 0 to 3). Click any pixel |
| `:pixel/X/Y` | Pixel details + a pre-filled paint form |
| `:painter/ADDRESS` | Profile, rank, wall share and all badges (✅ earned, 🔒 locked) |
| `:leaderboard` | Top 50 painters |
| `:seasons` · `:season/N` | Archive of finished murals |

| gnoweb realm page | Zoom zone | Painter profile |
|---|---|---|
| ![](docs/screenshots/gnoweb-realm.png) | ![](docs/screenshots/zoom-page.png) | ![](docs/screenshots/painter-page.png) |

---

## Tech Stack

| Layer | Technology |
|---|---|
| **Smart contract** | Gno realm (interpreted Go), interrealm crossing functions, `chain.Emit` events |
| **Network** | Gno.land Onyx testnet (`onyx-1`) |
| **On-chain UI** | gnoweb Markdown + `<gno-form>`, `<gno-columns>`, inline SVG |
| **Web app** | Vanilla HTML, CSS and JavaScript with Canvas 2D. Single file, no dependencies, no build |
| **Wallet** | Adena (`AddEstablish`, `GetAccount`, `DoContract`) |
| **Reads** | Tendermint2 RPC `abci_query` → `vm/qeval` |
| **Testing** | `gno test` with 14 tests, including crossing calls with `testing.SetRealm` |
| **Hosting** | GitHub Pages (web app) + Gno.land (realm) |

---

## Project Structure

```text
pixelpub/
├── assets/
│   └── logo.svg                 Project logo (README)
├── realm/                       The Gno realm (deploy this folder)
│   ├── gnomod.toml              Module path
│   ├── config.gno               Admin address + realm link
│   ├── pixelpub.gno             State, rules, ownership, badges, seasons
│   ├── actions.gno              Public transactions + events
│   ├── api.gno                  Read-only data API
│   ├── render.gno               gnoweb UI (SVG mural, forms, tables)
│   └── pixelpub_test.gno        14 tests
├── frontend/
│   └── index.html               Web app (source)
├── docs/
│   ├── index.html               Web app served by GitHub Pages
│   └── screenshots/             README images
├── scripts/
│   ├── setup.ps1 · setup.sh     Insert your address into the project
│   └── paint_art.ps1            Paints the Season 1 mural
├── README.md · SETUP_GUIDE.md · SUBMISSION_KIT.md
└── LICENSE
```

---

## Getting Started

### Prerequisites

- **Go 1.25+** and **Git**
- Gno tools, built from source:
  ```bash
  git clone https://github.com/gnolang/gno.git && cd gno
  go install ./gnovm/cmd/gno
  go install ./gno.land/cmd/gnokey
  ```
- The **Adena** wallet extension: [adena.app](https://adena.app)
- Testnet GNOT from [faucet.gno.land](https://faucet.gno.land). Deploying needs about 30 GNOT for the storage deposit.

### Test and Deploy

```bash
git clone https://github.com/Hajrajadoon/pixelpub.git
cd pixelpub

# 1. put YOUR address in the project (or use scripts/setup.sh on macOS/Linux)
powershell -ExecutionPolicy Bypass -File scripts/setup.ps1 -Address g1yourAddress

# 2. run the tests (expected: 14 PASS, ok)
cd realm
gno test -v .

# 3. deploy to the Onyx testnet
gnokey maketx addpkg -pkgpath "gno.land/r/g1yourAddress/pixelpub" -pkgdir . \
  -gas-fee 1000000ugnot -gas-wanted 200000000 -broadcast \
  -chainid onyx-1 -remote https://rpc.onyx.testnets.gno.land:443 mykey
```

> If you're running your own copy, the full step-by-step Windows guide is in **[SETUP_GUIDE.md](./SETUP_GUIDE.md)**.

### Run the Web App

```bash
# VS Code: right-click frontend/index.html → "Open with Live Server"
# or any static server:
npx serve frontend
```

- Open it and click **Connect Adena** (with the wallet on `onyx-1`).
- Add `?net=local` to use a local `gnodev` chain.
- While `PKG_PATH` still holds the placeholder, the app runs in a clearly labelled **preview mode** with sample data.

### Admin: Seasons

```bash
# close the current season, crown the champion, open a new themed canvas
gnokey maketx call -pkgpath "gno.land/r/g1yourAddress/pixelpub" -func "NewSeason" \
  -args "Gnomes at the bar" -gas-fee 1000000ugnot -gas-wanted 60000000 -broadcast \
  -chainid onyx-1 -remote https://rpc.onyx.testnets.gno.land:443 mykey
```

---

## Using the App

1. Open the **[web app](https://hajrajadoon.github.io/pixelpub/)** and click **Connect Adena**.
2. Pick a color with the palette or keys **1–9**.
3. **Click or drag** on the canvas. Up to 64 pixels are queued, shown with dashed outlines.
4. Click **✨ Paint on-chain** and approve once in Adena. Your pixels flash in.
5. Use **🔍 Inspect** (key **I**) to see who owns any pixel.
6. Set a **nickname** and raise a **toast** in the sidebar.
7. Open **View realm ↗** to see the same wall rendered by the chain itself.

| Section | What it shows |
|---|---|
| **Header** | Network status (green = live), realm link, your wallet |
| **Season bar** | Current season number and theme |
| **Stats** | Strokes this season, all-time strokes, painters, toasts |
| **Canvas** | Live wall with brush, inspect and grid tools, undo and clear |
| **Your stool** | Your pixels, wall share, strokes, toasts, crowns, badges, nickname |
| **Top painters** | Live leaderboard with badges |
| **The bar** | Toasts, newest first |
| **Live feed** | Every action, numbered |
| **Past seasons** | Thumbnails of archived murals with their champions |

**Keyboard shortcuts:** `1`–`9` color · `B` brush · `I` inspect · `G` grid · `Enter` paint · `Esc` clear · `Ctrl+Z` undo

---

## Design Decisions and Gas

| Decision | Why |
|---|---|
| **Canvas stored as 32 row objects** | Painting rewrites one small row instead of the whole wall, which keeps storage writes and gas low |
| **`PaintMany` (64 pixels per transaction)** | One signature for a whole drawing. About 31–34M gas per 64-pixel batch on Onyx |
| **URL-encoded SVG with run merging** | Same-color runs become one rectangle, and plain string building avoids the cost of base64 in the VM. A worst-case wall renders in ~133M gas, far below the 3B query limit |
| **Top-N leaderboard selection** | Avoids sorting every painter on each render, so it stays cheap as players grow |
| **No-op rejection** | Keeps transaction metrics honest and saves users from wasting fees |
| **Pipe-separated data API** | Trivial to parse from JavaScript and from other realms |
| **Static web app, no backend** | Nothing to host or attack. The chain is the backend |

Measured on Onyx: **deploy** 57.6M gas · **single pixel** 5.9M gas · **64-pixel batch** 31–34M gas.

---

## Security

- **Caller identity comes from the chain:** `cur.Previous().Address()` inside crossing functions, guarded by `cur.IsCurrent()`.
- **Admin-only actions** (`NewSeason`, `SetTheme`) check the caller against the configured admin address.
- **User text is sanitized:** links, images, HTML, tables, backslashes and control characters are stripped before anything reaches Markdown or the feed. Length is capped.
- **Strict input validation:** coordinates 0–31, colors 0–8, at most 64 pixels per batch, strict `x,y,c` parsing.
- **Web app escaping:** every value rendered in the browser is HTML-escaped.
- **No private keys or secrets** anywhere in the repo. Signing happens only inside the user's wallet.

---

## Limitations

- **Testnet:** Onyx may be reset by the Gno team. Murals would then need repainting.
- **32×32 canvas:** intentionally small for gas and readability. A larger, paged canvas is on the roadmap.
- **Seasons are admin-triggered:** they're manual today and could later be time-based or voted on.
- **Polling, not push:** the web app refreshes every 6 seconds through RPC.
- **Code is immutable once deployed:** upgrades ship as a new realm path.

---

## Live Snapshot

From the live realm on **1 December 2026**:

| Metric | Value |
|---|---|
| Season | **1**: *Opening night: paint anything you like* |
| Strokes this season / all-time | **453 / 453** |
| Pixels held by the top painter | 447 (43.7% of the wall) |
| Badges earned by the top painter | 🎨 🖌️ 🧑‍🎨 🏰 🌈 |
| Toasts raised | 1 |
| Feed actions | 11 |
| Automated tests | 14 passing |

> These numbers grow as more painters join. Check the [live realm](https://onyx.testnets.gno.land/r/g1cyfg3df96qdu6rhqm9gxwy830aggqvqhkn5pev/pixelpub) for the current state.

---

## Roadmap

- [x] On-chain 32×32 canvas with ownership and paint counts
- [x] Batch painting (64 pixels / transaction)
- [x] Leaderboard, 8 badges, nicknames, toasts
- [x] Seasons with on-chain archive and champion crowns
- [x] gnoweb UI with SVG mural, zones and `<gno-form>` painting
- [x] Web app with Adena, live updates and inspect tool
- [x] Public data API + events
- [ ] **Season NFTs:** mint each finished mural as a GRC721 to its champion
- [ ] **Timelapse replay** of every season
- [ ] **64×64 canvas** with paging
- [ ] **Guilds** that share territory
- [ ] **AI painter agent** built with gnomcp
- [ ] **Mainnet launch**

---

## Contributing

Contributions, ideas and feedback are welcome.

1. Fork the repository
2. Create a feature branch: `git checkout -b feature/your-feature`
3. Run the tests: `cd realm && gno test -v .`
4. Commit your changes: `git commit -m "Add your feature"`
5. Push the branch and open a Pull Request

> Never commit mnemonics, private keys or `.env` files.

---

## License

This project is released under the **MIT License**. See [`LICENSE`](./LICENSE).

---

## Author

Built by **[Hajrajadoon](https://github.com/Hajrajadoon)** for the **Gnome Tavern** builder program on Gno.land (November–December 2026).

---

<div align="center">

**[Live App](https://hajrajadoon.github.io/pixelpub/)** · **[Live Realm](https://onyx.testnets.gno.land/r/g1cyfg3df96qdu6rhqm9gxwy830aggqvqhkn5pev/pixelpub)** · **[Gno.land](https://gno.land)**

**PixelPub** · One wall. Every pixel on-chain. Paint your mark. 🍺

*Testnet project · Built with Gno*

</div>
