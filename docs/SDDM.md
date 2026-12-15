# SDDM theme

This rice uses a custom SDDM theme named **rice**. The theme follows the
active wallpaper palette, but its QML code is deliberately separated from
the data a user may write. This document explains the security model, how
syncing works, and how to maintain it.

> **Development machine status:** the root-owned + group model described
> here is live on the development machine as well (deployed to
> `/var/lib/rice-greeter/themes/rice`, `Current=rice`). The old deployed
> theme was left in place as a rollback while the new group membership
> becomes active at next login.

---

## 1. Security model

The SDDM greeter runs as the `sddm` user and shows the login screen. If a
regular user could write to `Main.qml` or other QML files, that user could
inject code running inside the greeter — enough to capture other users'
passwords. Therefore:

- **Theme code is root-owned.** `Main.qml`, `metadata.desktop`, fonts, and
  the license can only be changed via `sudo` (`./system/setup-system.sh`).
- **Only display data is group-writable.** `wallpaper.jpg` and
  `theme.conf` are owned by `root:rice-greeter` with mode `0664`. Members
  of the `rice-greeter` group can update colors and background without
  sudo, but cannot change code.
- **The background is baked in.** `$HOME` is usually `0700`, so the `sddm`
  user cannot read it. `sddm-theme-sync` writes the blurred result to
  `/var/lib/rice-greeter/themes/rice/wallpaper.jpg` instead of pointing at
  a file in the user home.
- **No sudo in the sync script.** `sddm-theme-sync` only writes two files
  that are already group-writable. If permissions are wrong, the script
  fails with a clear message instead of escalating privileges.

---

## 2. Locations and permissions

| Path | Owner | Mode | Writable by |
|---|---|---|---|
| `/var/lib/rice-greeter/` | `root:root` | `0755` | sudo |
| `/var/lib/rice-greeter/themes/` | `root:root` | `0755` | sudo |
| `.../themes/rice/` | `root:root` | `0755` | sudo |
| `.../themes/rice/Main.qml` | `root:root` | `0644` | sudo |
| `.../themes/rice/metadata.desktop` | `root:root` | `0644` | sudo |
| `.../themes/rice/DotGothic16-Regular.ttf` | `root:root` | `0644` | sudo |
| `.../themes/rice/OFL.txt` | `root:root` | `0644` | sudo |
| `.../themes/rice/wallpaper.jpg` | `root:rice-greeter` | `0664` | group |
| `.../themes/rice/theme.conf` | `root:rice-greeter` | `0664` | group |
| `/etc/sddm.conf.d/20-theme.conf` | `root:root` | `0644` | sudo |

Check the result:

```bash
stat -c '%U:%G %a %n' \
  /var/lib/rice-greeter/themes/rice/Main.qml \
  /var/lib/rice-greeter/themes/rice/wallpaper.jpg \
  /var/lib/rice-greeter/themes/rice/theme.conf
```

Correct result:

```
root:root             644 .../Main.qml
root:rice-greeter 664 .../wallpaper.jpg
root:rice-greeter 664 .../theme.conf
```

---

## 3. The `rice-greeter` group

`setup-system.sh` creates the `rice-greeter` system group and adds the
user running the installer to it.

```bash
getent group rice-greeter
id -nG "$USER" | tr ' ' '\n' | grep -x rice-greeter
```

Group membership only becomes active after **re-login**. That is why
`setup-system.sh` runs the first sync with:

```bash
sudo -u "$USER" -g rice-greeter sddm-theme-sync
```

This installs the background and colors immediately without waiting for a
reboot. After the next login, `rice-first-run.service` runs
`sddm-theme-sync` as the regular user.

---

## 4. Sync flow

```
active wallpaper
      │
      │  wallpaper-rotate
      ▼
palette-generate
      │  ~/.local/state/rice/theme-tokens.json
      ▼
sddm-theme-sync
      ├── wallpaper.jpg   1920x1080 blur + dim
      └── theme.conf      colors from Material 3 tokens (dark mode)
```

- `wallpaper-rotate` calls `palette-generate`, then `sddm-theme-sync`
  every time the wallpaper changes.
- `rice-first-run.service` calls `sddm-theme-sync` at every login, so the
  login screen always follows the latest wallpaper.
- `theme.conf` is derived from `theme-tokens.json`:

  ```toml
  [General]
  background=wallpaper.jpg
  card=...
  cardOpacity=0.86
  primary=...
  primaryHover=...
  onPrimary=...
  surface=...
  onSurface=...
  onSurfaceVariant=...
  outline=...
  error=...
  fontFamily=MesloLGS Nerd Font Mono
  ```

- `Main.qml` reads those values through the `config` object and has
  fallbacks when the config file does not exist yet.
- `sddm-theme-sync` writes with `cat > file`, not `mv` or `sed -i`, so the
  inode, owner, and group-writable mode never change.

Manual sync:

```bash
sddm-theme-sync
```

If it fails on permissions:

```bash
# make sure the group is active in this session
id -nG | tr ' ' '\n' | grep -x rice-greeter

# if not, log out and back in, or rerun the system setup
./system/setup-system.sh
```

---

## 5. Installing or updating theme code

Theme code lives in the repo:

```
home/.local/share/rice-greeter/theme/
├── Main.qml
├── metadata.desktop
├── theme.conf
├── wallpaper.jpg
├── DotGothic16-Regular.ttf
└── OFL.txt
```

After editing QML or metadata:

```bash
./system/setup-system.sh
```

The script:

1. re-copies the theme code as `root:root 0644`;
2. preserves/fixes `wallpaper.jpg` and `theme.conf` as
   `root:rice-greeter 0664`;
3. writes `/etc/sddm.conf.d/20-theme.conf`;
4. runs the first sync.

Never copy theme files into `/var/lib` with a plain `cp` — that can change
owner/mode and break the next sync.

---

## 6. Test the login screen without rebooting

```bash
timeout 8 sddm-greeter --test-mode \
  --theme /var/lib/rice-greeter/themes/rice
```

This tests that the QML loads, the font is found, the background is
readable, and the `theme.conf` colors apply. To see the theme SDDM
actually uses, log out or reboot.

Check the SDDM configuration:

```bash
cat /etc/sddm.conf.d/20-theme.conf
systemctl status sddm.service
journalctl -u sddm.service -b --no-pager | tail -50
```

---

## 7. Troubleshooting

| Symptom | Common cause | Fix |
|---|---|---|
| Login screen still uses the default theme | `20-theme.conf` not read, SDDM not using the right `ThemeDir` | check the file contents, run `systemctl restart sddm` from a TTY |
| Black login screen / QML error | broken `Main.qml` or missing Qt dependency | check `journalctl -u sddm`, restore the QML from the repo, run `setup-system.sh` |
| Background does not change | empty `wallpaper.current`, missing `magick`, or wrong write permission | run `wallpaper-rotate --next`, check `stat`, run `sddm-theme-sync` |
| `sddm-theme-sync: no write permission` | user not in the group or group not active yet | log out and back in, or run `./system/setup-system.sh` |
| Login colors do not match the desktop | `theme-tokens.json` not refreshed | run `palette-generate`, then `sddm-theme-sync` |
| Login fails after a theme change | niri session not registered | check `/usr/share/wayland-sessions/`, select the niri session in the greeter |
| Another DM conflicts | `gdm`/`lightdm`/`ly` still enabled | `sudo systemctl disable --now <dm>` then enable `sddm` |

To temporarily return to the stock theme:

```bash
sudo rm -f /etc/sddm.conf.d/20-theme.conf
sudo systemctl restart sddm
```

The custom theme stays in `/var/lib/rice-greeter`; reinstall it with
`./system/setup-system.sh`.

---

## 8. Uninstall

```bash
./uninstall.sh
```

The system part removes:

- `/etc/sddm.conf.d/20-theme.conf`;
- `/var/lib/rice-greeter`;
- the user from the `rice-greeter` group (the group is deleted if empty).

To keep the theme and only remove the `$HOME` files:

```bash
./uninstall.sh --keep-system
```

---

## 9. Why not `greetd` + `rice-greeter`?

`greetd` is another display manager. Switching to it means replacing the
whole login flow, systemd units, and PAM configuration — out of scope for
this rice. The existing SDDM theme already meets the needs: it follows the
palette, is safe from user modification, and needs no extra services.
