# Optional components

The core rice is deliberately kept small and self-contained. This document
records what is **not** part of the core: GUI apps, AUR packages, legacy
tools, remote access, and personal integrations. Everything here is
optional; the rice works without any of it.

---

## 1. Optional GUI apps

`packages/apps.txt` lists the apps referenced by keybinds or
`mimeapps.list`:

```
firefox
nautilus
pavucontrol
vlc
chromium
btop
fastfetch
xwayland-satellite
```

Install through the installer (asked separately):

```bash
./install.sh            # answer "yes" when asked about optional apps
./install.sh --no-apps  # skip
```

Or manually:

```bash
./packages/install-packages.sh --apps
```

`btop` and `fastfetch` are in `apps.txt` (optional). The btop theme is
already prepared; without btop installed that template simply goes
unused. If you don't need a particular browser or file manager, skip it —
the keybinds stay, their commands just won't be found until you install
the app.

---

## 2. Optional AUR packages

`packages/aur.txt` lists apps that are not in the official repos:

```
aionui-bin
android-studio
antigravity
antigravity-cli
antigravity-ide
flutter-bin
google-chrome
spotify
unionfs-fuse
vesktop
```

The installer does **not** install these automatically. You need `paru`
or `yay`:

```bash
./packages/install-packages.sh --aur
```

or:

```bash
paru -S --needed vesktop spotify
```

Notes:

- AUR packages are not reviewed by Arch. Read the `PKGBUILD` before
  installing.
- `vesktop` is used for the Discord integration; its color template
  (`vesktop.css.tpl`) lives in `~/.config/matugen/templates/` and is
  rendered by matugen into the Vesktop theme. Unused if you don't run
  Vesktop.
- `anydesk-bin` was briefly included with a `Hidden=true` autostart; it
  has since been removed from the repo and the development machine
  entirely.
- `unionfs-fuse` is only needed for manual overlay filesystems.

A `pacman -Qe` snapshot of the old machine used to ship in this repo as a
reference, but it has been removed: it listed the developer machine's
personal packages and was unrelated to what the installer installs.

---

## 3. Legacy tools no longer included

This repo used to carry a few personal wrappers. All of them were removed
from the core because they were not self-contained, pointed at folders
outside the repo, or duplicated functions the rice scripts now cover.

| Legacy tool | What it was | Status | Replacement in this rice |
|---|---|---|---|
| `ns` | wrapper to `~/.local/share/noctalia-suite/ns` | removed | none; the old shell is no longer used |
| `nocatoo` | wrapper to `~/.local/share/nocatoo/nocatoo` | removed | none; separate tool |
| `noctoprevi` | personal CLI (`start`, `stop`, `toggle`, `next`, `prev`, `status`, `doctor`) | removed | `wallpaper-rotate`, `wallpaper-picker` |
| `archpurge` | Arch package/cache cleaner | removed | manual `pacman -Sc`, `pacman -Rns` |
| `fixwall` | old-shell wallpaper fixer | removed | `rice-doctor` (palette now from matugen) |

If you still need one of these, maintain it in a separate repo and put
the wrapper in `~/.local/bin`. Never add absolute paths or old-machine
assumptions to this repo. For tools that only point at external folders,
the safe pattern is:

```bash
#!/usr/bin/env bash
set -euo pipefail
tool_dir="${XDG_DATA_HOME:-$HOME/.local/share}/nama-tool"
[ -x "$tool_dir/bin/nama-tool" ] || {
    echo "nama-tool is not installed in $tool_dir" >&2
    exit 1
}
exec "$tool_dir/bin/nama-tool" "$@"
```

---

## 4. Remote access (wayvnc)

The `wayvnc` autostart was removed from the rice. Opening VNC without
authentication and without a local bind is a security risk. If you really
need remote access, install and run it manually:

```bash
sudo pacman -S wayvnc
```

Minimal safe configuration:

```ini
# ~/.config/wayvnc/config
address=127.0.0.1
port=5900
enable_auth=true
username=youruser
password=...
```

Run it only when needed:

```bash
wayvnc 127.0.0.1 5900
```

Then reach it through an SSH tunnel from another machine:

```bash
ssh -L 5900:127.0.0.1:5900 user@host
```

Open `vnc://127.0.0.1:5900` in a VNC client. Never use `address=0.0.0.0`
unless you fully understand the risk and have a firewall in place. For
safer access, prefer Tailscale or an SSH tunnel over an open VNC port.

---

## 5. The old desktop shell (archive)

This rice used to run on a Quickshell-based desktop shell; its package has
been removed from the development machine and no plugins from that era
need maintaining in this repo anymore. This section is kept as an archive
note only.

If you previously installed plugins for the old shell, remove them cleanly
by deleting the old plugin folder under `~/.local/share/` and the shell
config under `~/.config/` if present. Do not delete `~/.local/state/rice/`:
that state directory holds the palette tokens used by `palette-generate`
and `sddm-theme-sync`. Rolling back to that era remains available via the
GitHub tag `v1.1.0`.

## 6. Personal integrations

Some things on the development machine are personal and intentionally not
in the repo:

- **Vesktop** — close-to-tray; its css theme is an adaptation of the system24 theme (MIT, refact0r) rendered from the active palette — see THIRD_PARTY_NOTICES. The color template is in
  the repo; the app's own settings are not.
- **Altus** — the `closeToTray`/`trayIcon` preset lives in
  `home/.config/Altus/settings.json`; the app itself is optional and is
  launched through the fish function `altus`. Launcher entries (desktop &
  fish) use `--disable-gpu` to save shared iGPU memory; drop that flag if
  video calls stutter.
- **zram / swappiness / systemd-oomd** — zram & swappiness come from
  CachyOS; `systemd-oomd` is enabled by the installer (the CachyOS preset
  is disabled — important on 8 GB RAM). On vanilla Arch, configure these
  yourself for similar behavior.
- **MariaDB** — installed for local development but not enabled: it now
  starts manually only (`sudo systemctl start mariadb`), because an
  always-on database server costs ~200 MB of idle RAM. The rice installer
  never enables it.
- **Personal wallpapers** — not included. Put yours in
  `~/Pictures/Wallpaper/`.

---

## 7. External themes and fonts

Already included:

- the **DotGothic16** font (OFL) for the SDDM theme;
- the QML SDDM theme.

Not included:

- the MesloLGS Nerd Font Mono font — installed via the `ttf-meslo-nerd`
  package;
- CJK fonts — `noto-fonts-cjk` if you need Japanese characters in the
  greeter;
- icon packs and cursors — use bundled ones or packages of your choice.

When adding a GTK/Qt theme or icon pack, register it through a matugen
template or the app's own config. Never copy static hex values into app
configs; colors must keep flowing from the palette.

---

## 8. Optional command summary

| Need | Command |
|---|---|
| GUI apps | `./packages/install-packages.sh --apps` |
| AUR packages | `./packages/install-packages.sh --aur` |
| inspect the lists | `cat packages/apps.txt packages/aur.txt` |
| remote access | install `wayvnc`, bind `127.0.0.1`, use an SSH tunnel |
| health check | `rice-doctor` |
| repo check | `./tests/validate.sh` |

---

## 9. Extra RAM-saving notes

- **Browser:** enable Memory Saver in Chromium (Settings → Performance →
  Memory Saver: Balanced/Maximum). The profile is not edited from the
  repo so it cannot clash with a running browser session.
- **Altus:** launch it through its desktop entry (fuzzel) or the fish
  function `altus` so the `--disable-gpu` flag from `altus-launcher` is
  active; opening the AppImage directly bypasses that flag. Its active
  PSS is dominated by the multi-account renderer (±1.7 GB in heavy use) —
  the savings come from `mem-mode hemat`, not the flag.
- **Lighter Spotify alternative:** `sudo pacman -S spotifyd ncspot` gives
  a terminal player far lighter than the desktop app. Not installed by
  this rice; install it to replace the Spotify app, then configure
  `~/.config/spotifyd/spotifyd.conf` (device_name/bitrate).
