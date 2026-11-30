# PixelPub: step-by-step setup guide (Windows + VS Code)

Follow the steps in order. Commands are for **PowerShell** on Windows. If you use macOS, Linux or WSL, they are the same except where noted.

Rough time: about 1.5–2 hours the first time, mostly installing tools.

---

## Step 0. Extract and open the project

1. Make a simple folder with **no spaces** in the path, for example `C:\dev`.
2. Right-click `pixelpub.zip` → **Extract All…** → choose `C:\dev`. You should now have `C:\dev\pixelpub\` containing `realm`, `frontend`, `scripts`, `README.md`, and so on.
   - If you end up with `C:\dev\pixelpub\pixelpub\`, move the inner folder up one level.
3. Open VS Code → **File → Open Folder…** → select `C:\dev\pixelpub`.
4. VS Code will suggest extensions (Go, Live Server, Even Better TOML). Click **Install All**.
5. Open the terminal inside VS Code: **Terminal → New Terminal** (or <kbd>Ctrl</kbd>+<kbd>`</kbd>).

---

## Step 1. Install the tools (one time)

You need **Git**, **Go 1.25 or newer**, and two Gno tools: `gno` (to test) and `gnokey` (to deploy).

1. Install Git: https://git-scm.com/download/win (keep the defaults).
2. Install Go: https://go.dev/dl/ (download the Windows `.msi`, version 1.25.x or newer).
3. **Close and reopen VS Code** so it sees the new tools, then check:
   ```powershell
   go version
   git --version
   ```
4. Build the Gno tools. In the VS Code terminal:
   ```powershell
   cd C:\dev
   git clone https://github.com/gnolang/gno.git
   cd gno
   go install ./gnovm/cmd/gno
   go install ./gno.land/cmd/gnokey
   ```
   This downloads a lot the first time (5–15 minutes).
5. Check that they work (reopen the terminal if a command is "not recognized"):
   ```powershell
   gno version
   gnokey --help
   ```
   > If they're still "not recognized", add `%USERPROFILE%\go\bin` to your PATH: Windows search → "Edit the system environment variables" → Environment Variables → Path → New → `%USERPROFILE%\go\bin`, then restart VS Code.

6. Tell `gno` where the Gno source lives. This is needed for `gno test`:
   ```powershell
   setx GNOROOT "C:\dev\gno"
   ```
   Then **restart VS Code** once more.

---

## Step 2. Create your key and get testnet GNOT

1. Create a key (pick a name, for example `mykey`):
   ```powershell
   gnokey add mykey
   ```
   It asks for a password, then prints a **24-word mnemonic. Write it down and keep it secret.**
2. Show your address:
   ```powershell
   gnokey list
   ```
   Copy the address that starts with `g1…` (40 characters).
3. Get testnet tokens from the faucet: https://faucet.gno.land. Choose the **Onyx** testnet and paste your `g1…` address.
   **You need about 40 GNOT:** deploying stores the code on-chain, which locks a deposit of about 27 GNOT, plus fees. Request more than once if needed.

> **Tip:** import the same 24 words into the **Adena** wallet (https://adena.app) so your browser wallet and gnokey use the same address. You'll be the PixelPub admin from both.

---

## Step 3. Put your address into the project

From the project folder (`C:\dev\pixelpub`):

```powershell
cd C:\dev\pixelpub
powershell -ExecutionPolicy Bypass -File scripts\setup.ps1 -Address g1YOURADDRESS
```
(macOS/Linux/WSL: `bash scripts/setup.sh g1YOURADDRESS`)

This replaces `YOUR_G1_ADDRESS` in `realm/gnomod.toml`, `realm/config.gno`, `frontend/index.html` and `README.md`.

**Manual alternative:** in VS Code press <kbd>Ctrl</kbd>+<kbd>Shift</kbd>+<kbd>H</kbd>, search `YOUR_G1_ADDRESS`, replace with your address, and click **Replace All**.

> ⚠️ Run this step **before** testing. `gno test` refuses the placeholder path.

---

## Step 4. Run the tests

```powershell
cd C:\dev\pixelpub\realm
gno test -v .
```
You should see 14 `PASS` lines and `ok`. If anything fails, copy the full output and ask for help.

---

## Step 5. Deploy to the Onyx testnet

From `C:\dev\pixelpub\realm` (all on **one line**; replace `g1YOURADDRESS`):

```powershell
gnokey maketx addpkg -pkgpath "gno.land/r/g1YOURADDRESS/pixelpub" -pkgdir . -gas-fee 1000000ugnot -gas-wanted 200000000 -broadcast -chainid onyx-1 -remote https://rpc.onyx.testnets.gno.land:443 mykey
```

Enter your password. Success looks like:
```
OK!
GAS USED: ...
STORAGE DELTA: ...
TX HASH: ...
```

Open your live realm (this is your **deployment link** for the submission):
**https://onyx.testnets.gno.land/r/g1YOURADDRESS/pixelpub**

### If something goes wrong
| Error | Fix |
|---|---|
| `insufficient funds` | Get more GNOT from the faucet (you need about 40). |
| `insufficient fee` | Raise `-gas-fee` to `10000000ugnot`. |
| `out of gas` | Raise `-gas-wanted` to `300000000`. |
| `package already exists` | It's already deployed at that path. Code is immutable, so to ship a new version deploy to a new path such as `.../pixelpubv` (**names can't end with a number**), and update `config.gno`, `gnomod.toml` and `PKG_PATH` in `frontend/index.html` to match. |
| `invalid package path` | The path must be exactly `gno.land/r/<your g1 address>/<lowercase letters>`. |

---

## Step 6. Paint your first pixels (test it live)

```powershell
gnokey maketx call -pkgpath "gno.land/r/g1YOURADDRESS/pixelpub" -func "Paint" -args 10 -args 12 -args 2 -gas-fee 1000000ugnot -gas-wanted 50000000 -broadcast -chainid onyx-1 -remote https://rpc.onyx.testnets.gno.land:443 mykey
```
Refresh the realm page and you'll see a red pixel. You can also paint straight from the gnoweb page with the **Paint** form.

**Admin:** open a new season with a theme. Only your address can do this:
```powershell
gnokey maketx call -pkgpath "gno.land/r/g1YOURADDRESS/pixelpub" -func "NewSeason" -args "Gnomes at the bar" -gas-fee 1000000ugnot -gas-wanted 60000000 -broadcast -chainid onyx-1 -remote https://rpc.onyx.testnets.gno.land:443 mykey
```
Use `SetTheme` to change the theme without resetting the canvas.

---

## Step 7. Run the web app locally

1. In VS Code, open `frontend/index.html`.
2. Right-click inside the file → **Open with Live Server** (or click **Go Live** at the bottom right).
   It opens at `http://127.0.0.1:5500/index.html`.
   > Use Live Server, not double-click. Wallet extensions don't work on `file://` pages.
3. Install **Adena** in Chrome (https://adena.app), import your wallet, and switch the network to **Onyx testnet** (`onyx-1`).
   If Onyx isn't in the list: Adena → Settings → Change Network → **Add Custom Network** → Chain ID `onyx-1`, RPC `https://rpc.onyx.testnets.gno.land:443`.
4. Click **Connect Adena**, pick a color, drag on the canvas, and click **✨ Paint on-chain**.

**Preview mode:** while `PKG_PATH` still contains `YOUR_G1_ADDRESS`, the app shows sample data and sends nothing on-chain. This is handy for checking the design.

---

## Step 8. Put the web app online (free, 2 minutes)

Pick one:
- **Netlify Drop:** go to https://app.netlify.com/drop and drag the **`frontend` folder** onto the page. You get a public link right away.
- **GitHub Pages:** in your repo, copy `frontend/index.html` to `docs/index.html`, then Settings → Pages → Deploy from branch → `main` / `/docs`.

Add the link to the table at the top of `README.md`.

---

## Step 9. Publish the code on GitHub

1. Create a new **public** repository on GitHub, for example `pixelpub`. Don't add a README.
2. In the VS Code terminal:
   ```powershell
   cd C:\dev\pixelpub
   git init
   git add .
   git commit -m "PixelPub: on-chain pixel mural for Gno.land"
   git branch -M main
   git remote add origin https://github.com/YOUR_GITHUB_NAME/pixelpub.git
   git push -u origin main
   ```

---

## Optional: local chain with gnodev

`gnodev` runs a local chain plus gnoweb that reloads when you edit files, which is great for recording a smooth demo. On Windows it's easiest inside **WSL** (Ubuntu):
```sh
cd ~/gno/contribs/gnodev && go install .
cd /mnt/c/dev/pixelpub/realm && gnodev .
```
Then open http://localhost:8888/r/g1YOURADDRESS/pixelpub, and open the web app with `?net=local` (for example `http://127.0.0.1:5500/index.html?net=local`). Switch Adena to its local `dev` network.
