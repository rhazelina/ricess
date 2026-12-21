# Third-party notices

This repo contains a few third-party components, included as-is (except
where noted below) so the rice can be installed without any plugin store.

## system24 (Vesktop theme adaptation)

The Vesktop theme (`home/.config/matugen/templates/vesktop.css.tpl`,
rendered to `rice.theme.css`) adapts the component CSS of
[system24](https://github.com/refact0r/system24) by refact0r (MIT):
panel labels, ascii titles/loader, the spotify bar, and unrounding
mechanics are adapted with attribution; colors come from this repo's
matugen palette tokens, fonts are local (MesloLGS Nerd Font Mono), and
no external CSS/font imports are used. Upstream preview screenshots were
not copied.
- Upstream: <https://github.com/refact0r/system24>

## midnight-discord (Vesktop foundation)

The Vesktop theme's structural layer (panel separation, top bar,
chatbar, user panel, dms button, window controls, transparency/blur,
animations, background image) adapts
[midnight-discord](https://github.com/refact0r/midnight-discord) by
refact0r (MIT), with attribution. Colors come from this repo's matugen
palette tokens, fonts are local, and no external CSS/font imports are
used. Upstream screenshots were not copied.

## Font

`home/.local/share/rice-greeter/theme/DotGothic16-Regular.ttf` is the
DotGothic16 font. Its OFL license text is in
`home/.local/share/rice-greeter/theme/OFL.txt`.

## SDDM theme

The SDDM theme in `home/.local/share/rice-greeter/theme/` is this repo's
own work (QML), using the DotGothic16 font above. No other third-party
theme code was copied.

## Screenshots

Screenshots in `docs/screenshots/` were taken on the development machine
and are used for documentation only. The DECK dashboard intentionally has
no screenshot here: it floats over other windows, and a capture could
publish whatever happens to be behind it.
