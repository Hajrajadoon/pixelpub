#!/usr/bin/env bash
# PixelPub setup for macOS / Linux / WSL.
# Puts your Gno address into every file that needs it.
#
# Usage (from the project folder):
#   bash scripts/setup.sh g1yourAddressHere
set -euo pipefail

ADDR="${1:-}"
if [[ ! "$ADDR" =~ ^g1[0-9a-z]{38}$ ]]; then
  echo "Usage: bash scripts/setup.sh g1yourAddressHere"
  echo "That does not look like a Gno address. Run 'gnokey list' to see yours."
  exit 1
fi

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
for f in realm/gnomod.toml realm/config.gno frontend/index.html README.md; do
  p="$ROOT/$f"
  [ -f "$p" ] || continue
  if grep -q "YOUR_G1_ADDRESS" "$p"; then
    sed -i.bak "s/YOUR_G1_ADDRESS/$ADDR/g" "$p" && rm -f "$p.bak"
    echo "updated $f"
  else
    echo "skipped $f (already set)"
  fi
done

echo
echo "Done. Your realm path is: gno.land/r/$ADDR/pixelpub"
