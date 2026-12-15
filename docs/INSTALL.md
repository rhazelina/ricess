# Installation

This guide covers a from-scratch install on **Arch Linux** or **CachyOS**.
The main installer is `./install.sh`; every step below can also be run
manually, piece by piece.

---

## 1. Prerequisites

- Arch Linux or CachyOS that already boots to a TTY.
- A regular user with `sudo` access. **Never run the installer as root.**
- An internet connection.
- A working `pacman` with an updated keyring:

  ```bash
  sudo pacman -Sy archlinux-keyring
  ```

- Roughly 2 GB of free disk space for core packages and themes.
- On CachyOS, the CachyOS repos may stay enabled; the installer uses plain
  `pacman` and does not care which repo provides a package.

The installer rejects non-Arch distros. The message reads roughly:

```
this rice is only for Arch/CachyOS (detected: ...)
```

---

## 2. Get the repo

```bash
git clone git@github.com:rhazelina/nockirice.git ~/.dotfiles
cd ~/.dotfiles
```

HTTPS works too:

```bash
git clone https://github.com/rhazelina/nockirice.git ~/.dotfiles
```

---

## 3. Run the installer

```bash
./install.sh
```

What it does, in order:

1. **Preflight** — checks Arch-based, not root, `pacman`, `sudo`, and the
   repo structure.
2. **Packages** — asks before installing:
   - `packages/rice.txt` — core packages (required);
   - `packages/apps.txt` — optional GUI apps (default: yes);
   - `packages/aur.txt` — optional AUR apps (default: no).
3. **Dotfiles** — copies `home/` into `$HOME`. Old files are backed up to
   `~/.dotfiles-backup/<timestamp>/`.
4. **Wallpaper + palette** — uses an existing wallpaper, or creates a
   default gradient one. Then builds the palette (matugen) and the
   lock-screen image.
5. **System** — creates the `rice-greeter` group, installs the root-owned
   SDDM theme, registers the theme, enables SDDM/NetworkManager/Bluetooth,
   sets fish as the shell.
6. **User services** — enables `swaybg`, `rice-first-run`, and the
   wallpaper rotation timer (Waybar & swaync are spawned by niri); masks
   `localsearch-3`, enables `systemd-oomd`.
7. **Verification** — checks the niri/Waybar/matugen configs, palette,
   fonts, SDDM theme, group, and services.

If a step fails, the installer stops and prints a message. Fix the cause
and rerun; the installer is idempotent.

### Installer options

```bash
./install.sh --dry-run                 # simulate, change nothing
./install.sh --link                    # symlink dotfiles into the repo
./install.sh --copy                    # copy files (default)
./install.sh --no-packages             # skip all packages
./install.sh --no-apps                 # skip apps.txt
./install.sh --no-aur                  # skip aur.txt
./install.sh --no-system               # skip the sudo steps
./install.sh --yes                     # no confirmations
```

First-run builds the palette from the active wallpaper and renders every
template with `palette-generate` (matugen). If you previously used the old
desktop shell, its settings are no longer read by this rice; the token
files under `~/.local/state/rice/` are the current palette tokens used by
`sddm-theme-sync`.

---

### Installing the legacy version (tag `v1.1.0`)

The Noctalia interface is frozen at tag `v1.1.0` as an archive anyone can
browse and download before choosing a version. To install it:

```bash
git clone https://github.com/rhazelina/nockirice.git
cd nockirice
git checkout v1.1.0
./install.sh
```

Warnings:

- This version is **unmaintained**: no bug fixes or version adjustments;
  it was tested against the ecosystem of its time (see the README at that
  tag).
- Install one whole version. Do not mix config files between versions —
  the two eras use different state paths (legacy uses its old directories,
  current uses the `rice` directories).
- To return to the current version: `git checkout main` and run
  `./install.sh` again.

---

## 4. Manual per-piece setup

If you don't want to use `install.sh`:

```bash
# 1. Core packages
./packages/install-packages.sh --core

# 2. Optional apps (optional)
./packages/install-packages.sh --apps

# 3. Dotfiles to $HOME
./bootstrap.sh --copy

# 4. System setup (sudo)
./system/setup-system.sh

# 5. Palette from the active wallpaper
palette-generate

# 6. User services
systemctl --user daemon-reload
systemctl --user enable --now swaybg.service \
    rice-first-run.service wallpaper-rotate.timer
```

Order matters: `bootstrap.sh` must run before `setup-system.sh` because
`setup-system.sh` calls `$HOME/.local/bin/sddm-theme-sync` and copies the
theme from `home/.local/share/rice-greeter/theme` in the repo.

To edit dotfiles straight from the repo, use `--link`:

```bash
./bootstrap.sh --link
```

In this mode the files in `$HOME` become symlinks into the repo. Don't use
`--link` if you plan to delete or move the repo.

---

## 5. First login

After the installer finishes:

1. Log out of the current session.
2. Log in through SDDM. Select the **niri** session.
3. `rice-first-run.service` will:
   - build the palette from the wallpaper;
   - render the templates;
   - sync the SDDM theme;
   - create the lock-screen image.

Check the result:

```bash
rice-doctor
```

If something fails, see [TROUBLESHOOTING.md](TROUBLESHOOTING.md).

---

## 6. Verification

Quick commands:

```bash
# Config
niri validate -c ~/.config/niri/config.kdl
python3 -c "import tomllib; tomllib.load(open('$HOME/.config/matugen/config.toml','rb'))"

# Services & bar
systemctl --user status swaybg.service
pgrep -x waybar

# Palette and wallpaper
cat ~/.local/state/wallpaper.current
ls -l ~/.config/rice/palettes/Wallpaper.json

# SDDM theme
stat -c '%U:%G %a %n' \
  /var/lib/rice-greeter/themes/rice/Main.qml \
  /var/lib/rice-greeter/themes/rice/wallpaper.jpg \
  /var/lib/rice-greeter/themes/rice/theme.conf

# Test the login screen without rebooting
timeout 8 sddm-greeter --test-mode \
  --theme /var/lib/rice-greeter/themes/rice
```

Correct permission output:

```
root:root               644  .../Main.qml
root:rice-greeter   664  .../wallpaper.jpg
root:rice-greeter   664  .../theme.conf
```

---

## 7. Test in a VM

Before using your main machine, a test install in a clean Arch/CachyOS VM
is recommended:

1. Install minimal Arch (no desktop environment).
2. Create a regular user with `sudo`.
3. Clone the repo and run `./install.sh --yes`.
4. Reboot.
5. Log in to niri, run `rice-doctor`, then test:
   - change wallpaper;
   - lock screen;
   - log out to SDDM;
   - open a terminal, the launcher, notifications;
   - unplug/replug an external monitor, then log out and back in.

The installer does not partition disks and does not touch the bootloader.
The only system changes are: the group, the SDDM theme,
`/etc/sddm.conf.d/20-theme.conf`, the default `graphical.target`, enabling
SDDM/NetworkManager/Bluetooth, the user shell, and masking
`localsearch-3.service` for the user.

---

## 8. Update

```bash
cd ~/.dotfiles
git pull
./install.sh --no-packages
```

To reinstall configs from the repo (including Waybar & matugen):

```bash
./install.sh --no-packages
```

Old files stay backed up to `~/.dotfiles-backup/` by bootstrap.

---

## 9. Uninstall

```bash
./uninstall.sh
```

What it does:

- disables the rice user services;
- backs up, then removes repo-tracked files from `$HOME`;
- removes the SDDM theme and `/etc/sddm.conf.d/20-theme.conf`;
- removes the user from the `rice-greeter` group.

Packages are **not** removed. State in `~/.local/state/rice/` (palette
tokens) and the wallpaper are also left behind so you can return without
losing data. To skip the system steps:

```bash
./uninstall.sh --keep-system
```

---

## 10. Command summary

| Command | Function |
|---|---|
| `./install.sh` | full installation |
| `./install.sh --dry-run` | simulation |
| `./bootstrap.sh --copy` | install dotfiles only |
| `./bootstrap.sh --link` | symlink dotfiles |
| `./system/setup-system.sh` | system setup only |
| `./packages/install-packages.sh --core` | core packages only |
| `./packages/install-packages.sh --apps` | optional apps |
| `./packages/install-packages.sh --aur` | optional AUR packages |
| `palette-generate` | build palette from active wallpaper |
| `wallpaper-rotate --next` | change wallpaper |
| `rice-doctor` | rice health check |
| `./tests/validate.sh` | run all repo tests |
| `./uninstall.sh` | remove rice |
