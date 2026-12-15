# Troubleshooting

Start with these two commands before changing anything:

```bash
rice-doctor
./tests/validate.sh
```

`rice-doctor` checks config files, palette, user services, SDDM, and
system services. `tests/validate.sh` checks the repo (syntax, configs,
layout fixtures, installer dry-run). If both pass, the problem is usually
in the running session, not in repo files.

---

## 1. Installer stops at preflight

| Message | Meaning | Fix |
|---|---|---|
| `this rice is only for Arch/CachyOS` | `/etc/os-release` is not Arch-based | use Arch/CachyOS, or install manually on another distro (unsupported) |
| `do not run as root` | installer was run with `sudo` | run as a regular user: `./install.sh` |
| `pacman not found` | not an Arch system | unsupported |
| `sudo not found` | `sudo` is not installed | `su -c 'pacman -S sudo'`, then add the user to `wheel` |
| `incomplete repo` | incomplete clone | clone again or check `git status` |

The installer does not partition disks and does not touch the bootloader.
When in doubt, first run:

```bash
./install.sh --dry-run
```

---

## 2. Bar colors / Waybar config do not change

Waybar reads the matugen-rendered `colors.css`. If a wallpaper change does
not recolor the bar or other apps:

```bash
palette-generate
pkill -SIGUSR2 waybar
grep -m1 '@define-color primary' ~/.config/waybar/colors.css
matugen image "$(cat ~/.local/state/wallpaper.current)" --type scheme-content \
    --mode dark --source-color-index 0 -c ~/.config/matugen/config.toml
```

The last line runs matugen without `--quiet` so template errors are
visible. If Waybar does not appear at all, run `waybar` from a terminal to
see its config errors directly:

```bash
waybar
```

---

## 3. Wallpaper does not change / palette does not follow

The correct order:

```bash
wallpaper-rotate --next
```

That command writes `~/.local/state/wallpaper.current`, restarts
`swaybg.service`, builds the palette, renders templates, and syncs SDDM.

Check step by step:

```bash
# 1. active wallpaper
cat ~/.local/state/wallpaper.current

# 2. the file exists
test -f "$(head -1 ~/.local/state/wallpaper.current)" && echo ok

# 3. wallpaper daemon
systemctl --user status swaybg.service

# 4. palette
ls -l ~/.config/rice/palettes/Wallpaper.json

# 5. render templates
palette-generate
```

Common causes:

- `~/Pictures/Wallpaper` is empty → put at least one `.jpg`/`.png`/`.webp`
  file there;
- `magick` is not installed → `sudo pacman -S imagemagick`;
- wallpaper moved/deleted → run `wallpaper-rotate --set PATH`;
- `swaybg.service` fails → check `journalctl --user -u swaybg.service -b`.

Change the wallpaper folder:

```bash
WALLPAPER_DIR=~/Gambar wallpaper-rotate --next
```

Check the daily auto-rotation with:

```bash
systemctl --user list-timers wallpaper-rotate.timer
```

---

## 4. Lock screen shows no image

`swaylock` reads `~/.config/swaylock/config`. The `image=` line is filled
automatically by `palette-generate` with the user's absolute path.

```bash
# rebuild the lock image
wallpaper-rotate --lock-only

# check the image= line
grep '^image=' ~/.config/swaylock/config

# check the file
ls -l ~/.local/share/wallpapers/lock-current.jpg
```

If `image=` is missing, run `palette-generate`; the script adds the line
when absent. If the lock screen is completely black, check that `swaylock`
is installed and `swayidle` calls the right command:

```bash
cat ~/.config/swayidle/config
```

---

## 5. User services fail or will not start

```bash
systemctl --user daemon-reload
systemctl --user status swaybg.service
systemctl --user status rice-first-run.service
journalctl --user -b --no-pager | grep -i waybar | tail -50
```

Common causes:

- `graphical-session.target` is not active yet → normal on a TTY; check
  after logging in to niri;
- the Wayland environment was not imported → check
  `~/.config/niri/cfg/autostart.kdl`;
- unit not enabled → `systemctl --user enable --now <unit>`;
- wrong unit name → `systemctl --user list-unit-files | grep -E 'swaybg|rice'`.

Re-enable all rice units:

```bash
systemctl --user enable --now \
  swaybg.service rice-first-run.service \
  wallpaper-rotate.timer
```

---

## 6. Fonts not applied

Check fonts:

```bash
fc-list | grep -i 'MesloLGS Nerd Font Mono'
fc-list | grep -i 'DotGothic16'
fc-match 'MesloLGS Nerd Font Mono'
```

If empty:

```bash
sudo pacman -S ttf-meslo-nerd
fc-cache -fv
```

The DotGothic16 font for the SDDM theme ships in the theme folder and is
loaded via `FontLoader`, so it does not need fontconfig. If Japanese
characters show as boxes in the greeter, install CJK fonts:

```bash
sudo pacman -S noto-fonts-cjk
```

The greeter font reloads at the next login session. There is no old shell
service to restart — the old desktop shell is no longer used by this rice.

---

## 7. NetworkManager / Bluetooth inactive

```bash
systemctl status NetworkManager.service
systemctl status bluetooth.service
rfkill list
```

Fix:

```bash
sudo systemctl enable --now NetworkManager.service
sudo systemctl enable --now bluetooth.service
```

If Bluetooth is blocked:

```bash
rfkill unblock bluetooth
```

`setup-system.sh` only enables a service when its package is installed.
If `bluez` is missing:

```bash
sudo pacman -S bluez bluez-utils
```

---

## 8. Memory saver mode

```bash
mem-mode status
mem-mode hemat
mem-mode penuh
```

`hemat` closes idle Vesktop, Altus, Spotify, and `opencode serve`.
Waybar is not disturbed. Chromium and IDEs are left alone.

If the bar is missing after saver mode:

```bash
pgrep -x waybar || setsid waybar >/dev/null 2>&1 &
```

Check usage:

```bash
free -m
zramctl
cat /proc/sys/vm/swappiness
```

---

## 9. Login screen (SDDM)

This topic has its own document: [SDDM.md](SDDM.md). Frequent symptoms:

| Symptom | Check |
|---|---|
| default theme | `cat /etc/sddm.conf.d/20-theme.conf` |
| black screen | `journalctl -u sddm.service -b` |
| background does not change | `sddm-theme-sync` and `stat` permissions |
| cannot log in | the niri session exists in `/usr/share/wayland-sessions/` |
| conflicting DM | `systemctl is-enabled gdm lightdm ly` |

Test the theme without logging out:

```bash
timeout 8 sddm-greeter --test-mode \
  --theme /var/lib/rice-greeter/themes/rice
```

---

## 10. Gathering info for a report

When asking for help or opening an issue, include:

```bash
# versions
niri --version
waybar --version
matugen --version
sddm --version
fish --version
uname -r

# distro
cat /etc/os-release

# status
rice-doctor
./tests/validate.sh

# logs
journalctl --user -b --no-pager | grep -i waybar | tail -100
journalctl --user -u rice-first-run.service -b --no-pager | tail -100
journalctl -u sddm.service -b --no-pager | tail -100
```

Never include passwords, tokens, or sensitive contents of `~/.local/state`.

---

## 11. Return to repo state

If you have tried many things and want a clean start:

```bash
cd ~/.dotfiles
git status                 # make sure no important local changes exist
./install.sh --no-packages
```

That reinstalls the dotfiles from the repo (including Waybar & matugen)
and backs up old files to `~/.dotfiles-backup/`, leaving packages and
wallpaper alone. To remove rice completely:

```bash
./uninstall.sh
```
