# rice — Arch / CachyOS · niri · Waybar

> 🇬🇧 English (primary). Bahasa Indonesia: [README.id.md](README.id.md) · Indonesian docs: [docs/id/](docs/id/)

Complete dotfiles for **Arch Linux** and **CachyOS** with the **niri**
compositor and **Waybar** bar. One color source: a Material 3 palette
derived by **matugen** from the active wallpaper. Change the wallpaper
and the whole desktop follows — bar, launcher, notifications, lock
screen, even the SDDM login screen. (The terminal is a deliberate
exception: Alacritty stays on a static Gruvbox theme.)

<p align="center">
  <img src="docs/screenshots/desktop.webp" alt="Desktop: niri + Waybar (current layout)" width="880">
</p>

This repo is intentionally **self-contained**: the custom SDDM theme,
fonts, color templates, and runtime scripts all live here. A new machine
only needs one command. The old desktop shell is no longer used — this
rice runs on niri + Waybar + DECK (see Notes at the end).

---

## Features

- **One palette for almost every app.** `palette-generate` (matugen)
  derives a palette from the wallpaper and re-renders the GTK, Qt, niri,
  Waybar, swaync, fuzzel, btop, swaylock, Vesktop, and DECK templates.
  Deliberate exception: the Alacritty terminal uses a static Gruvbox
  theme so its contrast stays stable on every wallpaper.
- **Retro pixel fastfetch.** Crescent-moon pixel logo + CACHYOS, short
  module keys, and static Gruvbox swatches that follow the terminal
  theme (`fastfetch-palette`). Run it with `ff`.
- **Flat Waybar following the palette.** Niri workspaces (numbers),
  launcher, wallpaper, power, CPU/RAM sysinfo, mpris, clock, weather,
  updates, swaync notifications (count + DND), network, audio,
  backlight, battery, and a permanent pill cluster (Bluetooth,
  nightlight, caffeine, tray).
- **DECK (`Mod+D`).** An ephemeral GTK4 dashboard: media, vitals,
  connections, calendar, updates, notifications, and quick actions.
  The process exits completely when closed, so idle RAM stays 0. Wallpaper rotation
  modes (pinned/daily/time-based/random) switch from the Waybar
  wallpaper icon (right-click), the DECK LINK zone, or `rice-menu`.
- **Custom SDDM.** Its own QML theme (retro DotGothic clock, 現在時刻
  kanji, Japanese + Indonesian dates, responsive font scaling). The
  installer deploys it root-owned; only `wallpaper.jpg` and
  `theme.conf` are group-writable (group `rice-greeter`) so they can be
  updated without sudo. See [docs/SDDM.md](docs/SDDM.md).
- **User systemd services.** The swaybg, first-run, and wallpaper
  rotation timer units are shipped and enabled by the installer — they
  can be restarted and inspected individually. Waybar and swaync are
  spawned directly from niri autostart.
- **Idempotent installer.** Packages are split into core/apps/AUR.
- **Docs and tests.** `tests/validate.sh`, monitor fixtures, and an
  Arch Linux CI workflow.

---

## Choose your version: Waybar (current) or Noctalia (legacy)

This repo has two interface eras. The current one is the only actively
maintained; the Noctalia one is frozen as an archive anyone can browse
and download **before** deciding what to install:

| Interface | Reference | Status |
|---|---|---|
| Current — niri + Waybar + DECK | `main` | actively maintained |
| Legacy — niri + Noctalia | tag **`v1.1.0`** | archive, unmaintained |

Legacy looks (from the `v1.1.0` tree; these files no longer exist on
`main`):

<p align="center">
  <img src="https://github.com/rhazelina/nockirice/blob/v1.1.0/docs/screenshots/widgets.webp" alt="Noctalia desktop widgets (legacy v1.1.0)" width="430">
  <img src="https://github.com/rhazelina/nockirice/blob/v1.1.0/docs/screenshots/desktop.webp" alt="Noctalia desktop (legacy v1.1.0)" width="430">
</p>

- Browse the legacy tree:
  [github.com/rhazelina/nockirice/tree/v1.1.0](https://github.com/rhazelina/nockirice/tree/v1.1.0)
- Download legacy:
  [tar.gz](https://github.com/rhazelina/nockirice/archive/refs/tags/v1.1.0.tar.gz) ·
  [zip](https://github.com/rhazelina/nockirice/archive/refs/tags/v1.1.0.zip)
- Download current:
  [main tarball](https://github.com/rhazelina/nockirice/archive/refs/heads/main.tar.gz)
- Official releases: [GitHub Releases](https://github.com/rhazelina/nockirice/releases)
  (created manually per interface tag; the tag archives above are always available).
- Install legacy via `git checkout v1.1.0` then `./install.sh` — see
  [docs/INSTALL.md](docs/INSTALL.md).
- Warning: legacy receives no fixes and was tested against the ecosystem
  versions of its time. Do not mix configs between versions — install
  one whole version (the two eras use different state paths).

---

## Screenshots

Terminal with retro pixel fastfetch — crescent-moon block logo +
CACHYOS, short module keys, and static Gruvbox swatches in the PALETTE row:

<p align="center">
  <img src="docs/screenshots/terminal.webp" alt="Retro pixel fastfetch" width="880">
</p>

Fuzzel launcher:

<p align="center">
  <img src="docs/screenshots/launcher.webp" alt="Fuzzel launcher" width="560">
</p>

The DECK dashboard summoned with `Mod+D` — media, vitals, connections,
calendar, updates, and notifications in one ephemeral panel. Deliberately
no screenshot: the panel floats over other windows, so a capture could
publish whatever is behind it.

Custom SDDM login screen — DotGothic clock, 現在時刻 kanji, Japanese +
Indonesian dates, with responsive font scaling:

<p align="center">
  <img src="docs/screenshots/sddm.webp" alt="Rice SDDM login screen" width="880">
</p>

---

## Requirements

- Arch Linux or CachyOS (other distros are rejected with a clear message).
- A regular user with `sudo` access. Never run the installer as root.
- An internet connection to fetch packages.
- A normal partitioning/systemd setup (the installer uses `systemctl`,
  `chsh`, and SDDM).

On laptops with hybrid GPUs or external monitors, niri uses each
monitor's preferred mode. Manual overrides can be added to
`~/.config/niri/cfg/display.kdl` (examples are included, commented out).

---

## Quick install

```bash
git clone git@github.com:rhazelina/nockirice.git ~/.dotfiles
cd ~/.dotfiles
./install.sh
```

The installer runs in order:

| Stage | Contents |
|---|---|
| 1 | preflight: Arch-based, not root, `pacman`, `sudo`, repo structure |
| 2 | core packages (`packages/rice.txt`), optional apps (`apps.txt`), optional AUR (`aur.txt`) |
| 3 | copy dotfiles to `$HOME` with automatic backups |
| 4 | prepare the default wallpaper, palette, and lock-screen image |
| 5 | system setup via sudo: group, SDDM theme, services, systemd-oomd, fish |
| 6 | enable user systemd services |
| 7 | verify configs, palette, fonts, theme, and services |

Common options:

```bash
./install.sh --dry-run                 # simulate, change nothing
./install.sh --link                    # symlink into the repo, handy for editing
./install.sh --no-packages             # machine is already complete
./install.sh --no-apps                 # skip optional GUI apps
./install.sh --no-aur                  # skip optional AUR packages
./install.sh --no-system               # skip the sudo steps
./install.sh --yes                     # no confirmations
```

The last desktop shell used by this rice is not installed and no longer
read; legacy state directories were renamed to the neutral `rice` name
(`~/.local/state/rice/`, `~/.config/rice/`).

### After the installer finishes

1. Log out and back in (or reboot) so the `rice-greeter` group and user
   services take effect.
2. Put images in `~/Pictures/Wallpaper/` for your own wallpapers.
3. Change wallpaper any time:

   ```bash
   wallpaper-rotate --next
   wallpaper-picker
   ```

4. Something looks off:

   ```bash
   rice-doctor
   ```

Test the login screen without rebooting:

```bash
timeout 8 sddm-greeter --test-mode --theme /var/lib/rice-greeter/themes/rice
```

---

## How the colors work

```
  ~/Pictures/Wallpaper/*
          │
          │  palette-generate (matugen, scheme-content)
          ▼
  ~/.local/state/rice/theme-tokens.json     full Material 3 (dark+light)
          │
          ├──► ~/.config/rice/palettes/Wallpaper.json   16 roles (compatibility)
          │
          └──► matugen renders every template
                    ├── GTK 3/4 · Qt5/6 · niri · Waybar · DECK
                    ├── swaync · fuzzel · btop · swaylock · Vesktop
                    └── SDDM (via sddm-theme-sync: blur + theme.conf)
```

`$HOME` is usually mode `700`, so the `sddm` user cannot read it. The
login background is therefore *baked* into `/var/lib/rice-greeter/`
(world-readable) instead of being read from the user home.

The terminal is deliberately not in this diagram: Alacritty uses a
static Gruvbox theme (`themes/gruvbox.toml`) that matugen does not render.

---

## Repo structure

```
.
├── install.sh                    # full automatic installation
├── uninstall.sh                  # remove rice files (packages are kept)
├── bootstrap.sh                  # copy $HOME files or run system setup
├── packages/
│   ├── rice.txt                  # core packages
│   ├── apps.txt                  # optional GUI apps
│   ├── aur.txt                   # optional AUR apps
│   └── install-packages.sh
├── system/
│   └── setup-system.sh           # group, SDDM, services, fish (sudo)
├── home/
│   ├── .config/                  # niri, Waybar, matugen, Alacritty, fuzzel,
│   │                             # swaync, deck, swaylock, GTK, Qt, fish, fastfetch, user systemd
│   ├── .local/bin/               # rice runtime scripts (incl. the DECK wrapper)
│   └── .local/share/
│       ├── rice/                 # DECK app (dashboard.py)
│       └── rice-greeter/         # SDDM theme + fonts + OFL
├── tests/
│   ├── validate.sh
│   └── fixtures/                 # niri output fixtures for layout tests
├── docs/
│   ├── INSTALL.md
│   ├── CONFIG.md
│   ├── SDDM.md
│   ├── TROUBLESHOOTING.md
│   ├── OPTIONAL.md
│   ├── id/                       # Indonesian translations of the docs above
│   └── screenshots/
├── README.id.md                  # Indonesian README
├── CHANGELOG.md
├── THIRD_PARTY_NOTICES.md
└── LICENSE
```

---

## User systemd services

These units are enabled by the installer on a new machine. `swaybg` and
`rice-first-run` are started explicitly from niri's `autostart.kdl`;
Waybar and swaync are spawned directly by niri.

| Unit | Function |
|---|---|
| `swaybg.service` | wallpaper daemon |
| `rice-first-run.service` | first-run + monitor layout adaptation at every login |
| `wallpaper-rotate.timer` | daily wallpaper rotation |

Waybar (bar), swaync (notifications), and other services started by niri
at startup: `swayosd-server`, `polkit-gnome`, `swayidle`, and `wl-paste`
for cliphist.

---

## Important keybinds

| Keybind | Action |
|---|---|
| `Mod+Ctrl+Return` | launcher (fuzzel) |
| `Mod+Return` | terminal (Alacritty) |
| `Mod+Shift+W` | wallpaper picker |
| `Mod+Ctrl+W` | next wallpaper |
| `Mod+Shift+M` | memory saver mode |
| `Mod+Ctrl+M` | memory status |
| `Mod+Alt+L` | lock screen |
| `Mod+Alt+K` | command menu (rice-menu) |
| `Mod+D` | DECK ephemeral dashboard (`Esc` closes, `1`–`6` actions) |
| `Mod+B` | browser (firefox) |
| `Mod+V` | clipboard history |

The full list is in `home/.config/niri/cfg/keybinds.kdl`.

---

## Documentation

- [Installation and manual setup](docs/INSTALL.md)
- [Configuration, palette, services, and monitor layout](docs/CONFIG.md)
- [SDDM theme security model and maintenance](docs/SDDM.md)
- [Troubleshooting](docs/TROUBLESHOOTING.md)
- [Optional apps and tools](docs/OPTIONAL.md)
- [Indonesian documentation](docs/id/)
- [Changelog](CHANGELOG.md)

---

## Contributing

Issues and pull requests are welcome. The workflow is the same one used
for local changes:

1. Edit files under `home/` in the repo (and on your live system via
   `bootstrap.sh --copy`, or just test from the repo copies).
2. Run `./tests/validate.sh` — it must stay green. It checks shell
   syntax, ShellCheck, config parsing, the DECK Python compile, and that
   no legacy names creep back into active code/config.
3. Keep the English and Indonesian docs (`README.md`/`README.id.md`,
   `docs/*.md`/`docs/id/*.md`) in sync when you change either.
4. Commit with a clear message; bump `CHANGELOG.md` for user-visible
   changes.

Code comments are mixed English/Indonesian historically; new comments in
English are preferred.

---

## Notes

- Legacy tools such as `ns`, `nocatoo`, `noctoprevi`, `archpurge`,
  `fixwall`, the old palette helper, and `rice-display-setup` are not
  part of this rice (the palette now comes from `palette-generate` /
  matugen). If you still use them, install and maintain them separately —
  see [docs/OPTIONAL.md](docs/OPTIONAL.md).
- The wallpaper rotates automatically every day at 07:00 via
  `wallpaper-rotate.timer`; disable that timer if you want a fixed wallpaper.
- `systemd-oomd` is enabled by the installer as an OOM guardrail. The
  CachyOS preset is `disabled`, so do not assume it is active just because
  you run CachyOS — especially important on 8 GB RAM.
- Tested on niri 26.04, Waybar 0.16, matugen 4.2, SDDM 0.21, and fish 4.9
  on CachyOS. `./install.sh` still runs `niri validate` and other config
  checks so version changes are caught early.

---

## License

Code and configuration in this repo: MIT — see [LICENSE](LICENSE).

Third-party plugins, the DotGothic16 font, and other components carry
their own licenses. See [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).
