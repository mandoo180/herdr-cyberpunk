#!/bin/sh
# Copies this layout into the Herdr app's home ($HERDR_APP_HOME, else ~/.config/herdr-app).
# Touches only layouts/cyberpunk.json, layouts/cyberpunk.svg, themes/cyberpunk.json and
# mods/cyberpunk/. The mod goes first and the layout last, so the layout never names a
# missing mod. It never switches the window.
set -eu
src=$(cd "$(dirname "$0")" && pwd)
app_home=${HERDR_APP_HOME:-$HOME/.config/herdr-app}
if [ ! -f "$app_home/AGENTS.md" ]; then
  echo "Herdr app home not found: $app_home (start Herdr once, or set HERDR_APP_HOME)" >&2
  exit 1
fi
mkdir -p "$app_home/mods/cyberpunk" "$app_home/themes" "$app_home/layouts"
cp -R "$src/mods/cyberpunk/." "$app_home/mods/cyberpunk/"
cp "$src/themes/cyberpunk.json" "$app_home/themes/cyberpunk.json"
cp "$src/layouts/cyberpunk.svg" "$app_home/layouts/cyberpunk.svg"
cp "$src/layouts/cyberpunk.json" "$app_home/layouts/cyberpunk.json"
if command -v herdr-app >/dev/null 2>&1; then
  herdr-app check "$app_home/mods/cyberpunk"
fi
echo "Installed into $app_home. Pick 'cyberpunk' in Settings > Look > Layout."
