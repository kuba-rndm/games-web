#!/bin/sh
# Copies the committed Paper Arcade microsite (paper_games/site at HEAD) into site/paper/.
# Only the microsite and its three games are public; the rest of paper_games (desk, roadmap) is not.
set -e
SRC="${PAPER_GAMES:-$HOME/_random/_vibecoding/paper_games}"
HERE="$(cd "$(dirname "$0")/.." && pwd)"
TMP="$(mktemp -d)"
git -C "$SRC" archive HEAD site | tar -x -C "$TMP"
rm -rf "$HERE/site/paper" && mkdir -p "$HERE/site/paper"
cp -R "$TMP/site/index.html" "$TMP/site/games" "$HERE/site/paper/"
rm -rf "$TMP"
echo "site/paper updated from $(git -C "$SRC" rev-parse --short HEAD); commit and push to deploy."
