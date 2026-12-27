# Configuration

This document explains how the repo's config works, which files are the
source of truth, and how to change them without breaking the palette flow.

---

## 1. File map

| Path | Contents |
|---|---|
| `home/.config/niri/config.kdl` | main niri config; includes `cfg/*.kdl` |
| `home/.config/niri/cfg/keybinds.kdl` | all keybinds |
| `home/.config/niri/cfg/display.kdl` | manual monitor overrides (empty by default) |
| `home/.config/niri/cfg/autostart.kdl` | app startup and `graphical-session.target` |
| `home/.config/niri/rice.kdl` | niri colors rendered by matugen |
| `home/.config/waybar/config.jsonc` + `style.css` | the Waybar bar |
| `home/.config/deck/style.css` (+ rendered `colors.css`) | DECK |
| `home/.local/share/rice/dashboard.py` | the DECK app (GTK4, called by the `dashboard` wrapper) |
| `home/.config/matugen/config.toml` (+ `config-light.toml`) | palette template registry |
| `home/.config/matugen/templates/*` | color templates (matugen inputs) |
| `home/.config/rice/palettes/Wallpaper.json` | generated 16-role palette (runtime) |
| `home/.local/state/rice/theme-tokens.json` | full Material tokens for SDDM |
| `home/.local/state/wallpaper.current` | active wallpaper path |
| `home/.config/systemd/user/*.service` | rice user services |
| `home/.config/swayidle/config` | idle and lock |
| `home/.local/bin/*` | rice runtime scripts |

Runtime files (`palettes/`, `state/`, `wallpaper.current`,
`lock-current.jpg`) are not stored in the repo. They are created by
`rice-first-run` or `palette-generate`.

---

## 2. Bar & palette: config and runtime

The bar uses Waybar: declarative config in
`~/.config/waybar/config.jsonc` + `style.css`, with colors from the
matugen-rendered `colors.css`. No GUI state layer overrides the config.
If the bar looks unchanged after a wallpaper switch:

```bash
palette-generate
pkill -SIGUSR2 waybar
```

Runtime palette tokens live in `~/.local/state/rice/`
(`theme-tokens.json`, `tokens-dark.txt`, `tokens-light.txt`) for their
consumers (`sddm-theme-sync`, `wallpaper-rotate`). The 16-role palette
`~/.config/rice/palettes/Wallpaper.json` is also still written by the
generator in the same format.

**DECK** (`Mod+D`) is an ephemeral GTK4 dashboard at
`~/.local/share/rice/dashboard.py` (called by the
`~/.local/bin/dashboard` wrapper). Its data comes from the same scripts
as the bar (playerctl, weather/updates caches, one-shot `swaync-client`,
nmcli, bluetoothctl, `/proc`, `/sys`) and its colors from the
matugen-rendered `~/.config/deck/colors.css`. The process exits
completely when closed — no daemon, no polling while closed.

**USB phone devices.** `device-usb` (status/open/eject, plus
`copy-to <path>` / `copy-from <path>`) opens detected phones/storage
through GVFS (MTP) or the file manager at their mount point — no sudo,
no manual mounting; copies to the phone land in its `Download/` folder,
copies from it land in `~/Downloads/HP-YYYYMMDD/`. DECK's LINK zone
shows the detected device name (e.g. "realme 13+ 5G · tersambung") with
Perangkat / Ke HP / Dari HP buttons (the last two open the native file
chooser / phone folder); `rice-menu` has the open entry. The `gvfs` +
`gvfs-mtp` packages are part of the core set.

**Bar layout (48px).** A flat 48px bar with `spacing` 10: numbered
workspaces (primary pill on the focused one only), CPU/RAM sysinfo in
one pill, mpris is a `custom/mpris` module driven by the
`waybar-mpris` script (long titles marquee in a 24-column window;
the script sleeps long without polling when nothing plays, and ticks
every 0.4s while a long title scrolls \u2014 see the script header),
icon-only backlight (percentage in the tooltip), and a permanent pill
tray cluster at the right edge (Bluetooth, nightlight, caffeine, tray
icons always visible — not a hover drawer). Group selectors in Waybar
0.16 use the bare group name (`#tray-drawer`, `#info`); a `#group-`
prefix does not match the widget node and silently disables group styles.

---

## 3. Palette flow

`palette-generate` is the only place allowed to derive colors:

```
wallpaper
   │  matugen image <image> --type scheme-content --mode dark/light --source-color-index 0
   ▼
~/.local/state/rice/theme-tokens.json     full tokens (dark+light)
   │
   ├──► ~/.config/rice/palettes/Wallpaper.json   16 roles + terminal
   │
   └──► matugen renders every template in ~/.config/matugen/config.toml
             ├── GTK 3/4
             ├── Qt5ct/Qt6ct
             ├── DECK (colors.css)
             ├── niri (rice.kdl)
             ├── Waybar (colors.css)
             ├── swaync (notifications)
             ├── fuzzel
             ├── btop
             ├── swaylock
             └── Vesktop (if present)
```

Matugen template inputs live in `~/.config/matugen/templates/` and are
registered in `~/.config/matugen/config.toml` as `[templates.<name>]`
with `input_path`/`output_path` (optional `post_hook`). Example:

```toml
[templates.btop]
input_path = "./templates/btop.theme.tpl"
output_path = "~/.config/btop/themes/rice.theme"
```

To add a template:

1. Create the `.tpl` input file in `~/.config/matugen/templates/`.
   Color variables: `{{colors.<role>.default.hex}}` (and other formats
   such as `hex_stripped`, `hex_alpha`).
2. Register it in `config.toml` with `input_path` and `output_path`.
3. Run `palette-generate`.
4. Check the output; on failure, run matugen without `--quiet` to see
   the template error.

Do not hardcode static colors into app configs — they would override
template output. Deliberate exception: Alacritty uses a static Gruvbox
theme (`themes/gruvbox.toml`) and is not rendered by matugen — its
template entry in the matugen `config.toml` has been removed.

### Terminal colors

The terminal does **not** follow the wallpaper palette: Alacritty uses
a static Gruvbox theme (`themes/gruvbox.toml`) so its contrast is stable
on every wallpaper. The fastfetch swatches (`fastfetch-palette`) are
static Gruvbox following the terminal, not matugen tokens. The
`terminal.normal`/`terminal.bright` keys in `Wallpaper.json` are still
written by the generator as compatibility data, but no terminal config
currently uses them.

---

## 4. Wallpaper and lock screen

The active wallpaper is stored as an absolute path in:

```
~/.local/state/wallpaper.current
```

Commands:

```bash
wallpaper-rotate --next       # next
wallpaper-rotate --prev       # previous
wallpaper-rotate --random     # random
wallpaper-rotate --set PATH   # specific file
wallpaper-rotate --current    # print active path
wallpaper-rotate --lock-only  # rebuild lock-current.jpg only
wallpaper-picker              # pick via fuzzel
```

**Rotation modes.** `wallpaper-mode` controls automatic changes (state in
`~/.local/state/wallpaper.mode`; no file means the `daily` default):

| Mode | Behavior |
|---|---|
| `pinned` | permanent lock: scheduled runs never change the wallpaper. Manual picks still work and the pin follows the new choice. |
| `daily` | rotate once a day at 07:00 (the previous behavior). |
| `timebased` | pick by time slot from filename keywords: Dawn 05–10, Day 10–16, Dusk 16–19, Night otherwise. |
| `random` | random wallpaper every hour. |

The timer now fires hourly and runs `wallpaper-rotate --scheduled`, which
applies the mode (daily only actually rotates once inside the 07:00
window). Switch modes with `wallpaper-mode <mode>`, `wallpaper-rotate
--pin`, the Waybar wallpaper icon (right-click cycles), the DECK LINK
zone Mode button, or `rice-menu`.

When the wallpaper changes, `wallpaper-rotate`:

1. writes `wallpaper.current`;
2. restarts `swaybg.service`;
3. calls `palette-generate` (palette + templates);
4. calls `sddm-theme-sync` (login background);
5. creates `~/.local/share/wallpapers/lock-current.jpg` (blur + card);
6. sends a notification.

The lock-screen image uses the active palette. `palette-generate` also
ensures the `image=` line in `~/.config/swaylock/config` points at that
image. Paths are not hard-coded in the repo.

Default folder: `~/Pictures/Wallpaper`. Override with:

```bash
WALLPAPER_DIR=~/Gambar wallpaper-rotate --next
```

---

## 5. User systemd services

Units live in `home/.config/systemd/user/`:

| Unit | Type | Function |
|---|---|---|
| `swaybg.service` | simple | wallpaper daemon |
| `rice-first-run.service` | oneshot | first-run at every login (default wallpaper, palette, SDDM, lock) |
| `wallpaper-rotate.service` | oneshot | wallpaper rotation |
| `wallpaper-rotate.timer` | timer | daily 07:00 schedule |

`niri` imports the Wayland environment and starts the services:

```kdl
spawn-sh-at-startup "systemctl --user import-environment WAYLAND_DISPLAY NIRI_SOCKET XDG_CURRENT_DESKTOP XDG_SESSION_TYPE; systemctl --user start swaybg.service rice-first-run.service waybar.service"
spawn-at-startup "swaync"
```

Services with `WantedBy=graphical-session.target` come up with it.
Waybar, the OSD (`swayosd-server`), the polkit agent, `swayidle`, and
the clipboard watch keep running via `spawn-at-startup`.

> **Development machine status:** notifications use swaync (spawned by
> niri); swaybg and rice-first-run are started explicitly from
> `autostart.kdl`; the timer is active from its unit.

Deliberately slimmed session (development machine): the geoclue demo
agent and limine notifications autostart entries are hidden via
`~/.config/autostart/` overrides shipped in this repo, portal backends
prefer `wlr;gtk` (`xdg-desktop-portal/portals.conf`), and the GNOME
portal backend, `playerctld`, and at-spi are masked locally. Personal
project services (databases, watchers) are never enabled by the installer.

Useful commands:

```bash
systemctl --user status swaybg.service
systemctl --user restart swaybg.service
systemctl --user list-timers wallpaper-rotate.timer
journalctl --user -u rice-first-run.service -b
pkill -SIGUSR2 waybar   # reload Waybar style after a palette change
```

---

## 6. Keybinds

All keybinds are in `home/.config/niri/cfg/keybinds.kdl`. Rice scripts
are called with `spawn-sh` so `$HOME` expands:

```kdl
Mod+D { spawn-sh "exec \"$HOME/.local/bin/dashboard\""; }
```

Never use absolute user paths in the niri config.

Keybinds worth remembering:

| Keybind | Action |
|---|---|
| `Mod+Ctrl+Return` | fuzzel |
| `Mod+Return` | Alacritty |
| `Mod+Shift+W` | wallpaper picker |
| `Mod+Ctrl+W` | next wallpaper |
| `Mod+Shift+M` | mem-mode saver |
| `Mod+Ctrl+M` | mem-mode status |
| `Mod+Alt+L` | lock |
| `Mod+Alt+K` | rice-menu |
| `Mod+D` | DECK (ephemeral dashboard; `Esc` closes, `1`–`6` bottom actions) |
| `Mod+V` | clipboard history |
| `Mod+Shift+Q` | wlogout |

---

## 7. btop and other apps

`btop` uses the template `home/.config/matugen/templates/btop.theme.tpl`
rendered to `~/.config/btop/themes/rice.theme`. `btop.conf` only points
at `color_theme = "rice"`.

Other apps follow the same pattern: the app config stores paths/options,
colors come from templates. To add an app, create a user template and
register it in the matugen `config.toml` — do not copy hex values into
app configs.

---

## 8. Fish and PATH

`home/.config/fish/config.fish`:

- loads the CachyOS config **only if that file exists**;
- adds `~/.local/bin` to PATH;
- adds `~/.kilo/bin` only if that folder exists.

No user paths are hard-coded. To add a personal tool, guard the folder
check the same way as above.

---

## 9. Editing and validating

Recommended flow:

```bash
cd ~/.dotfiles
# edit files under home/...
./tests/validate.sh
git diff
```

`tests/validate.sh` checks:

- syntax of all scripts;
- ShellCheck;
- JSON and TOML;
- `niri validate`;
- Waybar config parsing;
- matugen config parsing;
- DECK `dashboard.py` compilation;
- no hard-coded user paths;
- no legacy tool references in active code/config;
- executable bits;
- Waybar & matugen config presence;
- installer dry-run.

If you edit the config currently in use, run `bootstrap.sh --copy` again
or use `--link` from the start. For niri config,
`niri msg action load-config-file` is enough, and niri also reloads
automatically when files change. DECK needs no reload: close and reopen
it (`Mod+D`). The old desktop shell is no longer used, so there is no
reload command for it.
