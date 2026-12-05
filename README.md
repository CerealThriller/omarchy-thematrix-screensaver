# TheMatrix Screensaver for Omarchy

Matrix rain for [Omarchy](https://omarchy.org)'s screensaver, in your theme's
own accent color. Made for the
[TheMatrix theme](https://github.com/CerealThriller/omarchy-the-matrix-theme)
(neon `#00FF41`), but it follows whatever theme is active.

Omarchy's built-in screensaver has a matrix effect, but its color is fixed
(a soft `#92BE92`) and can't be changed. This replaces the screensaver's
launcher with one that opens a fullscreen window on every monitor running
[ttfx](https://github.com/ChrisBuilds/terminaltexteffects) matrix rain in your
theme's colors.

- Rain uses the theme's `accent` color plus two darker shades; the bright
  drop heads use `bright_foreground`.
- The rain falls onto your screensaver banner
  (`~/.config/omarchy/branding/screensaver.txt`). TheMatrix theme ships a
  `THE MATRIX` banner; see its README.
- Any key, mouse movement, switching focus, or locking the screen ends it.
- Omarchy's screensaver settings (idle timing in `shell.json`, the
  Screensaver toggle) keep working.

## Install

Needs `ttfx`, `foot`, and `jq` (all included with Omarchy).

```bash
git clone https://github.com/CerealThriller/omarchy-thematrix-screensaver.git
cd omarchy-thematrix-screensaver
./install.sh
```

The installer asks for your password to copy two scripts into
`/usr/local/bin`:

- `omarchy-launch-screensaver`, which takes over from Omarchy's launcher
- `omarchy-thematrix-screensaver`, which draws the rain on one monitor

Omarchy puts its own commands ahead of `/usr/local/bin`, so the installer
also adds a small PATH block to `~/.config/hypr/hyprland.lua` (unless you
already have one). **Log out and back in** after installing.

Preview it any time:

```bash
omarchy-launch-screensaver force
```

## Uninstall

```bash
./uninstall.sh
```

It removes both scripts and the PATH block, and puts back a launcher the
installer backed up, if there was one. Log out and back in afterwards.

## Notes

- This replaces a part of Omarchy, so an Omarchy update that changes how the
  screensaver starts could stop it working. If the screensaver goes back to
  Omarchy's own effects, check this repo for an update.
- Tested on Omarchy with Hyprland 0.57 (Lua config).
- If you use the
  [Screensaver Panel](https://github.com/brianirish/omarchy-screensaver-panel)
  plugin, its effect pinning doesn't apply while this is installed: it's
  always matrix rain. Idle timing and banner editing still work.

## Credits

- [ttfx](https://github.com/ChrisBuilds/terminaltexteffects) for the
  matrix effect.
- A fan homage to The Matrix (1999). Not affiliated with or endorsed by
  Warner Bros.

## License

MIT
