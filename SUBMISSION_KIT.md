# PixelPub: submission kit for Gnome Tavern

Submissions close **December 18, 2026 at 01:00 UTC** (06:00 in Pakistan time on December 18). Aim to submit by **December 16** so you have a buffer.

---

## 1. Checklist (matches the hackathon requirements)

- [ ] Realm deployed and working on the Onyx testnet → deployment link `https://onyx.testnets.gno.land/r/g1YOURADDRESS/pixelpub`
- [ ] Public GitHub repo
- [ ] Genuine Gno component → the `realm/` folder (a stateful realm with tests)
- [ ] README explaining what it does and how to use it → `README.md` (fill in the links table at the top)
- [ ] Demo video (2–3 minutes) showing it working
- [ ] Short description (below)
- [ ] Name has no "Gno" prefix and no official-looking branding ✔ ("PixelPub")
- [ ] At least a few real painters before you submit (friends, the Discord channel)

---

## 2. Short description (paste into DoraHacks)

**One-liner:**
> PixelPub is a living pixel mural on Gno.land: a shared 32×32 canvas where every pixel is a transaction, painters battle for territory, earn badges, and finished seasons are archived on-chain forever.

**Description:**
> PixelPub turns a Gno realm into a multiplayer pixel wall. Anyone can paint pixels, and every pixel stores who painted it. Painting over someone takes their pixel, so the leaderboard ranks painters by the territory they hold right now. Painters unlock 8 badges, pick unique nicknames and raise "toasts" (short public messages) at the bar.
>
> Each season has a theme. When the admin closes it, the finished mural is archived on-chain with its stats, and the top painter is crowned Season Champion.
>
> It works in two places. Inside gnoweb, the realm's Render() draws a full-color SVG mural with zoomable zones, click-a-pixel paint forms (gno-form), leaderboard, live feed and season archive, with no extra software needed. The web app lets you drag to paint up to 64 pixels and sign a single Adena transaction.
>
> Technical highlights: row-based storage so each paint rewrites only one small object; a URL-encoded SVG renderer with run merging; top-N ranking that stays cheap with many players; sanitized user text; events for every action; a public read API (CanvasData, PixelInfo, LeaderData, FeedData…) that other realms can import; and 14 tests covering logic, rendering and crossing calls.

**Category:** dApp / Realm (game + social)

---

## 3. Demo video script (about 2.5 minutes)

Record with OBS Studio (free) or the Windows Game Bar (<kbd>Win</kbd>+<kbd>G</kbd>). Use 1080p and turn on your microphone. Before recording, paint some art so the wall isn't empty.

| Time | Show | Say |
|---|---|---|
| 0:00–0:15 | Web app home | "This is PixelPub, a living pixel mural on Gno.land. Every pixel on this wall is stored in a Gno realm and remembers who painted it." |
| 0:15–0:45 | Connect Adena, pick a color, drag a line, click Paint, sign | "I connect Adena, pick a color, and drag. I can queue up to 64 pixels and sign one transaction for all of them… and there they are, flashing in on the wall." |
| 0:45–1:05 | Inspect tool on a pixel, then the leaderboard | "Inspect shows who owns any pixel. Painting over someone takes their pixel, so the leaderboard ranks territory you hold right now." |
| 1:05–1:20 | Set a nickname, raise a toast | "I can pick a nickname and raise a toast at the bar. Everything is on-chain." |
| 1:20–1:50 | gnoweb realm page: SVG mural, zone → pixel → pre-filled form | "No web app needed: the realm renders itself in gnoweb. Here's the mural as SVG, zones to zoom into, and clicking a pixel opens a pre-filled paint form." |
| 1:50–2:10 | Painter page with badges; Past seasons | "Painters unlock badges. Each season has a theme, and when it closes the mural is archived on-chain and the top painter is crowned." |
| 2:10–2:30 | VS Code: `gno test -v .` passing; `api.gno` | "Under the hood: row-based storage to keep gas low, a public data API other realms can import, events for indexers, and 14 passing tests. Come paint with us!" |

Upload to YouTube as **Unlisted** (or Public) and put the link in the README and the submission.

---

## 4. Suggested 6-day plan

| Day | Goal |
|---|---|
| **Day 1** | SETUP_GUIDE steps 0–6: tools, key, faucet, tests, deploy, first pixels. |
| **Day 2** | Steps 7–9: web app live with Adena, hosted on Netlify, code on GitHub. Set your first season theme. |
| **Day 3** | Get real users: post in the `#gnome-tavern-hackathon` Discord channel, invite friends, paint some art. Create an X account for PixelPub. |
| **Day 4** | Make it yours: tweak colors, text and theme, add your name to the README. Take fresh screenshots from the testnet. |
| **Day 5** | Record and upload the demo video. Finish the README links. **Submit on DoraHacks.** |
| **Day 6** | Buffer for anything that went wrong. Keep inviting painters. |

---

## 5. After the hackathon: the Builder Retention Prize

The retention prize pays up to 3× more at months 3 and 6 if the project stays alive. Here's how PixelPub fits each criterion:

| Criterion | PixelPub plan |
|---|---|
| Live on mainnet | Deploy the same realm to mainnet once you're paid in GNOT. |
| ≥1 release or deployment per month | Ship one roadmap feature a month: season NFTs (GRC721), timelapse replay, a 64×64 canvas, guilds, a gnomcp AI painter. |
| 50 → 100 unique users | Weekly themed seasons, Discord art battles, "paint your project's logo" events for other hackathon teams. |
| 500 → 1,500 transactions | Each pixel batch, toast and name is a transaction, and seasons give people a reason to come back. (Never fake activity: team or new wallets don't count and manipulation is disqualifying.) |
| 20 → 50 monthly active users | A new season every 1–2 weeks with a crown at stake. |
| Adoption (another project imports it) | Offer the read API: other realms can show the live mural on their home page with `pixelpub.CanvasData()`. Help one team do it. |
| 200 → 500 community members | Post the finished mural every season on X and Telegram. People love sharing pixel art. |
| 2 public updates per month | A season recap and a dev update each month. |

---

## 6. Important notes

- Don't use the "Gno" prefix in your project name, repo name or social handles.
- Each upload is permanent, so test with `gno test` before deploying a new version.
- Judges value something that **works when they click it**. Paint a nice mural on the testnet before submitting so the page looks alive.
- Make the project yours: read the code, change the theme and texts, and be ready to explain how it works.
