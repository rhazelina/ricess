# Konfigurasi

Dokumen ini menjelaskan bagaimana config repo ini bekerja, file mana yang
menjadi sumber kebenaran, dan cara mengubahnya tanpa merusak alur palet.

---

## 1. Peta file

| Path | Isi |
|---|---|
| `home/.config/niri/config.kdl` | config utama niri; meng-include `cfg/*.kdl` |
| `home/.config/niri/cfg/keybinds.kdl` | semua keybind |
| `home/.config/niri/cfg/display.kdl` | override monitor manual (default kosong) |
| `home/.config/niri/cfg/autostart.kdl` | startup aplikasi dan `graphical-session.target` |
| `home/.config/niri/rice.kdl` | warna niri yang dirender matugen |
| `home/.config/waybar/config.jsonc` + `style.css` | bar Waybar |
| `home/.config/deck/style.css` (+ `colors.css` hasil render) | DECK |
| `home/.local/share/rice/dashboard.py` | aplikasi DECK (GTK4, dipanggil wrapper `dashboard`) |
| `home/.config/matugen/config.toml` (+ `config-light.toml`) | daftar template palet |
| `home/.config/matugen/templates/*` | template warna (input matugen) |
| `home/.config/rice/palettes/Wallpaper.json` | palet 16-role hasil generate (runtime) |
| `home/.local/state/rice/theme-tokens.json` | token Material lengkap untuk SDDM |
| `home/.local/state/wallpaper.current` | path wallpaper aktif |
| `home/.config/systemd/user/*.service` | service user rice |
| `home/.config/swayidle/config` | idle dan lock |
| `home/.local/bin/*` | skrip runtime rice |

File runtime (`palettes/`, `state/`, `wallpaper.current`, `lock-current.jpg`)
tidak disimpan di repo. File itu dibuat oleh `rice-first-run` atau
`palette-generate`.

---

## 2. Bar & palet: config dan runtime

Bar memakai Waybar: config deklaratif di `~/.config/waybar/config.jsonc` +
`style.css`, dengan warna dari `colors.css` hasil render matugen. Tidak ada
lapisan state GUI yang menimpa config. Kalau tampilan bar tidak berubah
setelah ganti wallpaper:

```bash
palette-generate
pkill -SIGUSR2 waybar
```

Token palet runtime tetap disimpan di `~/.local/state/rice/`
(`theme-tokens.json`, `tokens-dark.txt`, `tokens-light.txt`) demi
kompatibilitas konsumen lama (`sddm-theme-sync`, fastfetch,
`wallpaper-rotate`); isinya murni data token palet.
Palet 16-role `~/.config/rice/palettes/Wallpaper.json` juga tetap
ditulis generator dengan format yang sama.

**DECK** (`Mod+D`) adalah dashboard sesaat GTK4 di
`~/.local/share/rice/dashboard.py` (dipanggil wrapper
`~/.local/bin/dashboard`). Datanya dari script yang sama dengan bar
(playerctl, cache cuaca/updates, `swaync-client` one-shot, nmcli,
bluetoothctl, `/proc`, `/sys`) dan warnanya dari
`~/.config/deck/colors.css` hasil render matugen. Prosesnya mati
total saat ditutup — tidak ada daemon atau polling saat tertutup.

**Perangkat HP via USB.** `device-usb` (status/open/eject, plus
`copy-to <path>` / `copy-from <path>`) membuka HP/penyimpanan yang
terdeteksi lewat GVFS (MTP) atau file manager di titik mount-nya —
tanpa sudo, tanpa mount manual; salinan ke HP masuk folder `Download/`-nya,
salinan dari HP masuk `~/Downloads/HP-YYYYMMDD/`. Zona LINK DECK
menampilkan nama perangkat yang terdeteksi (mis. "realme 13+ 5G ·
tersambung") dengan tombol Perangkat / Ke HP / Dari HP (dua terakhir
membuka pemilih file bawaan / folder HP); `rice-menu` punya entri yang
sama. Paket `gvfs` + `gvfs-mtp` termasuk set inti.

**Layout bar (48px).** Bar datar setinggi 48px dengan `spacing` 10:
workspaces angka (pill primary hanya pada yang fokus), sysinfo
CPU/RAM satu pill, mpris adalah modul `custom/mpris` yang digerakkan
script `waybar-mpris` (judul panjang berjalan dalam jendela 24 kolom;
script tersebut tidur panjang tanpa polling saat tidak ada yang
diputar, dan berdetik tiap 0,4 dtk selama judul panjang bergeser \u2014
lihat header script),
backlight ikon-only (persen di tooltip), dan cluster tray permanen
berbentuk pill di ujung kanan (Bluetooth, nightlight, caffeine, ikon
tray selalu terlihat — bukan drawer hover). Selector grup di Waybar
0.16 memakai nama grupnya saja (`#tray-drawer`, `#info`); awalan
`#group-` tidak cocok dengan node widget dan membuat style grup
tidak terapply sama sekali.

---

## 3. Alur palet

`palette-generate` adalah satu-satunya tempat yang boleh menurunkan warna:

```
wallpaper
   │  matugen image <image> --type scheme-content --mode dark/light --source-color-index 0
   ▼
~/.local/state/rice/theme-tokens.json     token lengkap (dark+light)
   │
   ├──► ~/.config/rice/palettes/Wallpaper.json   16 role + terminal
   │
   └──► matugen merender semua template di ~/.config/matugen/config.toml
             ├── GTK 3/4
             ├── Qt5ct/Qt6ct
             ├── DECK (colors.css)
             ├── niri (rice.kdl)
             ├── Waybar (colors.css)
             ├── swaync (notifikasi)
             ├── fuzzel
             ├── btop
             ├── swaylock
             └── Vesktop (kalau ada)
```

Template input matugen ada di `~/.config/matugen/templates/` dan
didaftarkan di `~/.config/matugen/config.toml` sebagai
`[templates.<nama>]` dengan `input_path`/`output_path` (opsional
`post_hook`). Contoh:

```toml
[templates.btop]
input_path = "./templates/btop.theme.tpl"
output_path = "~/.config/btop/themes/rice.theme"
```

Kalau menambah template baru:

1. Buat file input `.tpl` di `~/.config/matugen/templates/`.
   Variabel warna: `{{colors.<role>.default.hex}}` (dan format lain seperti
   `hex_stripped`, `hex_alpha`).
2. Daftarkan di `config.toml` dengan `input_path` dan `output_path`.
3. Jalankan `palette-generate`.
4. Cek hasilnya; kalau gagal, jalankan matugen tanpa `--quiet` untuk
   melihat error template.

Jangan menaruh warna statis di config app karena akan menimpa hasil
template. Pengecualian yang disengaja: Alacritty memakai tema statis
Gruvbox (`themes/gruvbox.toml`) dan tidak dirender matugen — entri
template Alacritty di `config.toml` matugen dinonaktifkan (dikomentari).

### Warna terminal

Terminal **tidak** mengikuti palet wallpaper: Alacritty memakai tema
statis Gruvbox (`themes/gruvbox.toml`) agar kontrasnya stabil di semua
wallpaper. Swatch fastfetch (`fastfetch-palette`) juga statis Gruvbox
mengikuti terminal, bukan token matugen. Kunci
`terminal.normal`/`terminal.bright` di `Wallpaper.json` tetap ditulis
generator sebagai data kompatibilitas, tetapi tidak dipakai config
terminal mana pun saat ini.

---

## 4. Wallpaper dan lock screen

Wallpaper aktif disimpan sebagai path absolut di:

```
~/.local/state/wallpaper.current
```

Perintah:

```bash
wallpaper-rotate --next       # berikutnya
wallpaper-rotate --prev       # sebelumnya
wallpaper-rotate --random     # acak
wallpaper-rotate --set PATH   # pilih file tertentu
wallpaper-rotate --current    # cetak path aktif
wallpaper-rotate --lock-only  # buat ulang lock-current.jpg saja
wallpaper-picker              # pilih lewat fuzzel
```

**Mode rotasi.** `wallpaper-mode` mengatur perubahan otomatis (state di
`~/.local/state/wallpaper.mode`; tanpa file berarti default `daily`):

| Mode | Perilaku |
|---|---|
| `pinned` | kunci permanen: run terjadwal tidak pernah mengganti wallpaper. Ganti manual tetap bisa dan pin ikut pindah ke pilihan baru. |
| `daily` | rotasi sekali sehari pukul 07:00 (perilaku lama). |
| `timebased` | pilih berdasarkan slot waktu dari kata di nama file: Dawn 05–10, Day 10–16, Dusk 16–19, Night selebihnya. |
| `random` | acak tiap jam. |

Timer kini berjalan per jam dan menjalankan `wallpaper-rotate --scheduled`
yang menerapkan mode ini (daily hanya benar-benar berganti sekali di
jendela 07:00). Ganti mode dengan `wallpaper-mode <mode>`,
`wallpaper-rotate --pin`, ikon wallpaper di Waybar (klik kanan siklus),
tombol Mode di zona LINK DECK, atau `rice-menu`.

Saat wallpaper diganti, `wallpaper-rotate`:

1. menulis `wallpaper.current`;
2. restart `swaybg.service`;
3. memanggil `palette-generate` (palet + template);
4. memanggil `sddm-theme-sync` (background login);
5. membuat `~/.local/share/wallpapers/lock-current.jpg` (blur + kartu);
6. mengirim notifikasi.

Gambar lock screen memakai warna dari palet aktif. `palette-generate` juga
memastikan baris `image=` di `~/.config/swaylock/config` menunjuk ke gambar
tersebut. Path tidak di-hardcode di repo.

Folder default: `~/Pictures/Wallpaper`. Bisa dioverride:

```bash
WALLPAPER_DIR=~/Gambar wallpaper-rotate --next
```

---

## 5. Service systemd user

Unit ada di `home/.config/systemd/user/`:

| Unit | Tipe | Fungsi |
|---|---|---|
| `swaybg.service` | simple | wallpaper daemon |
| `rice-first-run.service` | oneshot | first-run tiap login (wallpaper default, palet, SDDM, lock) |
| `wallpaper-rotate.service` | oneshot | rotasi wallpaper |
| `wallpaper-rotate.timer` | timer | jadwal harian 07:00 |

`niri` meng-import environment Wayland lalu menyalakan
`graphical-session.target`:

```kdl
spawn-sh-at-startup "systemctl --user import-environment WAYLAND_DISPLAY NIRI_SOCKET XDG_CURRENT_DESKTOP XDG_SESSION_TYPE; systemctl --user start swaybg.service rice-first-run.service waybar.service"
spawn-at-startup "swaync"
```

Service dengan `WantedBy=graphical-session.target` ikut naik. Waybar, OSD
(`swayosd-server`), polkit agent, `swayidle`, dan clipboard watch tetap
dijalankan lewat `spawn-at-startup`.

> **Status mesin pengembangan:** notifikasi memakai swaync (spawn dari
> niri); swaybg dan
> rice-first-run distart eksplisit dari `autostart.kdl`; timer aktif
> dari unit.

Sesi yang sengaja dirampingkan (mesin pengembangan): entri autostart
agen demo geoclue dan notifikasi limine disembunyikan lewat override
`~/.config/autostart/` yang ikut di repo ini, backend portal
mengutamakan `wlr;gtk` (`xdg-desktop-portal/portals.conf`), dan backend
portal GNOME, `playerctld`, serta at-spi di-mask secara lokal. Service
proyek pribadi (database, watcher) tidak pernah di-enable installer.

Perintah berguna:

```bash
systemctl --user status swaybg.service
systemctl --user restart swaybg.service
systemctl --user list-timers wallpaper-rotate.timer
journalctl --user -u rice-first-run.service -b
pkill -SIGUSR2 waybar   # muat ulang style Waybar setelah ganti palet
```

---

## 6. Keybind

Semua keybind ada di `home/.config/niri/cfg/keybinds.kdl`. Script rice dipanggil
dengan `spawn-sh` supaya `$HOME` diekspansi:

```kdl
Mod+D { spawn-sh "exec \"$HOME/.local/bin/dashboard\""; }
```

Jangan memakai path absolut user di config niri.

Keybind yang perlu diingat:

| Keybind | Aksi |
|---|---|
| `Mod+Ctrl+Return` | fuzzel |
| `Mod+Return` | Alacritty |
| `Mod+Shift+W` | wallpaper picker |
| `Mod+Ctrl+W` | wallpaper berikutnya |
| `Mod+Shift+M` | mem-mode hemat |
| `Mod+Ctrl+M` | mem-mode status |
| `Mod+Alt+L` | lock |
| `Mod+Alt+K` | rice-menu |
| `Mod+D` | DECK (dashboard sesaat; `Esc` menutup, `1`–`6` aksi bawah) |
| `Mod+V` | clipboard history |
| `Mod+Shift+Q` | wlogout |

---

## 7. btop dan app lain

`btop` memakai template `home/.config/matugen/templates/btop.theme.tpl` yang
dirender ke `~/.config/btop/themes/rice.theme`. `btop.conf` hanya
menunjuk `color_theme = "rice"`.

App lain mengikuti pola yang sama: config app menyimpan path/opsi, warna
berasal dari template. Kalau menambah app baru, buat template user dan daftarkan
di `config.toml` matugen, jangan menyalin nilai hex ke config app.

---

## 8. Fish dan PATH

`home/.config/fish/config.fish`:

- memuat config CachyOS **hanya kalau file itu ada**;
- menambahkan `~/.local/bin` ke PATH;
- menambahkan `~/.kilo/bin` hanya kalau folder itu ada.

Tidak ada path user yang di-hardcode. Untuk menambah tool pribadi, tambahkan
pengecekan folder seperti contoh di atas.

---

## 9. Mengedit dan memvalidasi

Alur yang disarankan:

```bash
cd ~/.dotfiles
# edit file di home/...
./tests/validate.sh
git diff
```

`tests/validate.sh` mengecek:

- sintaks semua skrip;
- ShellCheck;
- JSON dan TOML;
- `niri validate`;
- parse config Waybar;
- parse config matugen;
- kompilasi `dashboard.py` (DECK);
- tidak ada path user hardcoded;
- tidak ada referensi tool lama;
- executable bit;
- keberadaan config Waybar & matugen;
- dry-run installer.

Kalau mengedit config yang sedang dipakai, jalankan `bootstrap.sh --copy` lagi
atau `--link` sejak awal. Untuk config niri, `niri msg action load-config-file`
cukup dan niri juga memuat ulang otomatis saat file berubah. DECK tidak
perlu reload: tutup lalu buka lagi (`Mod+D`). Shell Rice tidak lagi
dipakai, jadi tidak ada perintah reload Rice.
