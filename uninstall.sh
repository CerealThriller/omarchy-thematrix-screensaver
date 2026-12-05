#!/bin/bash

# Remove thematrix-screensaver and go back to Omarchy's own screensaver.

set -e

for file in /usr/local/bin/omarchy-launch-screensaver /usr/local/bin/omarchy-thematrix-screensaver; do
  if [[ -f $file ]] && grep -q 'thematrix-screensaver' "$file"; then
    sudo rm "$file"
    echo "Removed $file"
  fi
done

# Put back a launcher install.sh moved aside, if there was one
backup=$(ls -t /usr/local/bin/omarchy-launch-screensaver.bak.* 2>/dev/null | head -1)
if [[ -n $backup && ! -e /usr/local/bin/omarchy-launch-screensaver ]]; then
  sudo mv "$backup" /usr/local/bin/omarchy-launch-screensaver
  echo "Restored your previous launcher from $backup"
fi

hypr="$HOME/.config/hypr/hyprland.lua"
if [[ -f $hypr ]] && grep -q 'BEGIN thematrix-screensaver' "$hypr"; then
  sed -i '/-- BEGIN thematrix-screensaver/,/-- END thematrix-screensaver/d' "$hypr"
  echo "Removed the PATH block from $hypr (takes effect at next login)."
fi

echo "Omarchy's screensaver is back."
