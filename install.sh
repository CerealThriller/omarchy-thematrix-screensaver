#!/bin/bash

# Install thematrix-screensaver. Run from a terminal: it asks for your
# password (sudo) to copy two scripts into /usr/local/bin.

set -e
cd "$(dirname "$0")"

for cmd in ttfx foot jq hyprctl; do
  command -v "$cmd" >/dev/null || { echo "Missing $cmd. Install it first (omarchy pkg add $cmd)." >&2; exit 1; }
done

launcher=/usr/local/bin/omarchy-launch-screensaver
if [[ -e $launcher ]] && ! grep -q 'thematrix-screensaver' "$launcher"; then
  backup="$launcher.bak.$(date +%s)"
  echo "Backing up your existing $launcher to $backup"
  sudo mv "$launcher" "$backup"
fi

sudo install -m 0755 bin/omarchy-launch-screensaver bin/omarchy-thematrix-screensaver /usr/local/bin/
echo "Installed to /usr/local/bin."

# Omarchy puts its own bin directory ahead of /usr/local/bin, so the stock
# launcher would still win. Put /usr/local/bin first in the session PATH.
hypr="$HOME/.config/hypr/hyprland.lua"
if [[ -f $hypr ]] && ! grep -q 'table.insert(path_entries, 1, "/usr/local/bin")' "$hypr"; then
  cat >>"$hypr" <<'LUA'

-- BEGIN thematrix-screensaver
-- /usr/local/bin ahead of Omarchy's bin dir, so the screensaver override wins.
local omarchy_bin = (os.getenv("OMARCHY_PATH") or "/usr/share/omarchy") .. "/bin"
local path_entries = {}
for entry in (os.getenv("PATH") or "/usr/local/bin:/usr/bin"):gmatch("[^:]+") do
  if entry ~= omarchy_bin and entry ~= "/usr/local/bin" then
    table.insert(path_entries, entry)
  end
end
table.insert(path_entries, 1, omarchy_bin)
table.insert(path_entries, 1, "/usr/local/bin")
hl.env("PATH", table.concat(path_entries, ":"))
-- END thematrix-screensaver
LUA
  echo "Added a PATH block to $hypr."
  echo "Log out and back in so the screensaver picks it up."
fi

echo "Preview it now with: omarchy-launch-screensaver force"
