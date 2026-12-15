# rice — Arch / CachyOS · niri · Waybar

> 🇮🇩 Versi Bahasa Indonesia. English version: [README.md](README.md)

Dotfiles lengkap untuk **Arch Linux** dan **CachyOS** dengan compositor
**niri** dan bar **Waybar**. Satu sumber warna: palet Material 3 yang
diturunkan **matugen** dari wallpaper aktif. Ganti wallpaper, seluruh desktop
ikut berubah — bar, terminal, launcher, notifikasi, lock screen, sampai
layar login SDDM.

<p align="center">
  <img src="docs/screenshots/desktop.webp" alt="Desktop niri + Waybar (tata letak terkini)" width="880">
</p>

Repo ini sengaja dibuat **self-contained**: tema SDDM kustom, font,
template warna, dan skrip runtime ikut disimpan di sini. Mesin baru cukup
menjalankan satu perintah. Shell desktop lama sudah tidak dipakai —
rice ini berjalan di atas niri + Waybar + DECK (lihat Catatan di akhir).

---

## Fitur

- **Satu palet untuk hampir semua app.** `palette-generate` (matugen)
  menurunkan palet dari wallpaper, lalu me-render ulang template GTK, Qt,
  niri, Waybar, swaync, fuzzel, btop, swaylock, Vesktop, dan DECK.
  Pengecualian yang disengaja: terminal Alacritty memakai tema statis
  Gruvbox agar kontrasnya stabil di semua wallpaper.
- **Fastfetch retro pixel.** Logo piksel bulan sabit + CACHYOS, kunci modul
  pendek, dan swatch Gruvbox statis yang mengikuti tema terminal
  (`fastfetch-palette`). Jalankan dengan `ff`.
- **Bar Waybar datar mengikuti palet.** Workspaces niri (angka), launcher,
  wallpaper, daya, sysinfo CPU/RAM, mpris, jam, cuaca, updates, notifikasi
  swaync (jumlah + DND), jaringan, audio, backlight, baterai, dan cluster
  pill permanen (Bluetooth, nightlight, caffeine, tray).
- **DECK (`Mod+D`).** Dashboard sesaat GTK4: media, vitals, koneksi,
  kalender, update, notifikasi, dan aksi cepat. Prosesnya mati total
  saat ditutup, jadi idle tetap RAM 0. Mode rotasi wallpaper
  (permanen/harian/per waktu/acak) diganti dari ikon wallpaper Waybar
  (klik kanan), zona LINK DECK, atau `rice-menu`.
- **SDDM kustom.** Tema QML sendiri (jam retro DotGothic, kanji 現在時刻,
  tanggal Jepang + Indonesia, skala font responsif). Installer memasangnya
  root-owned; hanya `wallpaper.jpg` & `theme.conf` yang group-writable
  (grup `rice-greeter`) sehingga bisa diperbarui tanpa sudo. Mesin
  pengembangan repo ini masih memakai model lama (direktori milik user) —
  lihat [docs/SDDM.md](docs/id/SDDM.md).
- **Service systemd user.** Unit swaybg, first-run, dan timer rotasi
  wallpaper tersedia dan di-enable installer — bisa di-restart dan dicek
  sendiri-sendiri. Waybar dan swaync dijalankan langsung dari autostart
  niri.
- **Installer idempoten.** Paket dipisah core/apps/AUR.
- **Dokumentasi dan tes.** Ada `tests/validate.sh`, fixture monitor, dan CI
  Arch Linux.

---

## Pilih versi: Waybar (terkini) atau Noctalia (legacy)

Repo ini punya dua era interface. Versi terkini adalah satu-satunya yang
dirawat aktif; versi Noctalia dibekukan sebagai arsip yang bisa dilihat
dan diunduh siapa pun **sebelum** memutuskan memasang:

| Interface | Acuan | Status |
|---|---|---|
| Terkini — niri + Waybar + DECK | `main` | dirawat aktif |
| Legacy — niri + Noctalia | tag **`v1.1.0`** | arsip, tidak dirawat |

Tampilan legacy (dari tree tag `v1.1.0`; file-file ini tidak ada lagi di
`main`):

<p align="center">
  <img src="https://github.com/rhazelina/nockirice/blob/v1.1.0/docs/screenshots/widgets.webp" alt="Desktop widgets Noctalia (legacy v1.1.0)" width="430">
  <img src="https://github.com/rhazelina/nockirice/blob/v1.1.0/docs/screenshots/desktop.webp" alt="Desktop Noctalia (legacy v1.1.0)" width="430">
</p>

- Jelajahi tree legacy:
  [github.com/rhazelina/nockirice/tree/v1.1.0](https://github.com/rhazelina/nockirice/tree/v1.1.0)
- Unduh legacy:
  [tar.gz](https://github.com/rhazelina/nockirice/archive/refs/tags/v1.1.0.tar.gz) ·
  [zip](https://github.com/rhazelina/nockirice/archive/refs/tags/v1.1.0.zip)
- Unduh terkini:
  [tarball main](https://github.com/rhazelina/nockirice/archive/refs/heads/main.tar.gz)
- Semua rilis resmi: [GitHub Releases](https://github.com/rhazelina/nockirice/releases)
  (dibuat manual per tag interface; arsip tag di atas selalu tersedia).
- Legacy dipasang lewat `git checkout v1.1.0` lalu `./install.sh` — lihat
  [docs/INSTALL.md](docs/id/INSTALL.md).
- Peringatan: legacy tidak menerima perbaikan dan teruji pada versi
  ekosistem saat itu. Jangan mencampur config antarversi — pasang satu
  versi utuh (path state kedua era berbeda).

---

## Tampilan

Terminal dengan fastfetch retro pixel — logo blok bulan sabit + CACHYOS,
kunci modul pendek, dan swatch Gruvbox statis di baris PALETTE.

<p align="center">
  <img src="docs/screenshots/terminal.webp" alt="Fastfetch retro pixel" width="880">
</p>

Launcher fuzzel:

<p align="center">
  <img src="docs/screenshots/launcher.webp" alt="Launcher fuzzel" width="560">
</p>

Dashboard DECK yang dipanggil dengan `Mod+D` — media, vitals, koneksi,
kalender, update, dan notifikasi dalam satu panel sesaat. Sengaja tanpa
screenshot: panelnya melayang di atas jendela lain, jadi tangkapan layar
bisa ikut mempublikasikan isi jendela di belakangnya.

Layar login SDDM kustom — jam DotGothic, kanji 現在時刻, tanggal Jepang +
Indonesia, dengan skala font responsif:

<p align="center">
  <img src="docs/screenshots/sddm.webp" alt="Layar login SDDM rice" width="880">
</p>

---

## Persyaratan

- Arch Linux atau CachyOS (distro lain ditolak dengan pesan jelas).
- User biasa dengan akses `sudo`. Jangan jalankan installer sebagai root.
- Koneksi internet untuk mengambil paket.
- Partisi/systemd yang normal (installer memakai `systemctl`, `chsh`, dan SDDM).

Kalau memakai laptop dengan hybrid GPU atau monitor eksternal, niri akan
memakai mode preferred masing-masing monitor. Override manual bisa ditambahkan
di `~/.config/niri/cfg/display.kdl` (contohnya sudah ada, dalam komentar).

---

## Instalasi cepat

```bash
git clone git@github.com:rhazelina/nockirice.git ~/.dotfiles
cd ~/.dotfiles
./install.sh
```

Installer berjalan berurutan:

| Tahap | Isi |
|---|---|
| 1 | preflight: Arch-based, bukan root, `pacman`, `sudo`, struktur repo |
| 2 | paket inti (`packages/rice.txt`), aplikasi opsional (`apps.txt`), AUR opsional (`aur.txt`) |
| 3 | salin dotfiles ke `$HOME` dengan backup otomatis |
| 4 | siapkan wallpaper default, palet, dan gambar lock screen |
| 5 | setup sistem via sudo: grup, tema SDDM, service, systemd-oomd, fish |
| 6 | enable systemd user service |
| 7 | verifikasi config, palet, font, tema, dan service |

Opsi yang sering dipakai:

```bash
./install.sh --dry-run                 # simulasi, tidak mengubah apa pun
./install.sh --link                    # symlink ke repo, enak untuk mengedit
./install.sh --no-packages             # mesin sudah lengkap
./install.sh --no-apps                 # lewati aplikasi GUI opsional
./install.sh --no-aur                  # lewati paket AUR
./install.sh --no-system               # lewati langkah sudo
./install.sh --yes                     # tanpa konfirmasi
```

Direktori state token memakai nama netral `rice`
(`~/.local/state/rice/`), dan tema SDDM bernama `rice`. Shell desktop
lama tidak lagi diinstal dan tidak lagi dibaca rice ini.

### Setelah installer selesai

1. Logout lalu login ulang (atau reboot) supaya grup `rice-greeter` dan
   service user aktif.
2. Taruh gambar di `~/Pictures/Wallpaper/` kalau ingin wallpaper sendiri.
3. Ganti wallpaper kapan saja:

   ```bash
   wallpaper-rotate --next
   wallpaper-picker
   ```

4. Kalau ada yang aneh:

   ```bash
   rice-doctor
   ```

Tes layar login tanpa reboot:

```bash
timeout 8 sddm-greeter --test-mode --theme /var/lib/rice-greeter/themes/rice
```

---

## Cara kerja warna

```
  ~/Pictures/Wallpaper/*
          │
          │  palette-generate (matugen, scheme-content)
          ▼
  ~/.local/state/rice/theme-tokens.json     Material 3 lengkap (dark+light)
          │
          ├──► ~/.config/rice/palettes/Wallpaper.json   16 role (kompatibilitas)
          │
          └──► matugen merender semua template
                    ├── GTK 3/4 · Qt5/6 · niri · Waybar · DECK
                    ├── swaync · fuzzel · btop · swaylock · Vesktop
                    └── SDDM (via sddm-theme-sync: blur + theme.conf)
```

`$HOME` biasanya bermode `700`, jadi user `sddm` tidak bisa membacanya.
Karena itu background login di-*bake* ke `/var/lib/rice-greeter/`
(world-readable), bukan dibaca langsung dari home user.

Terminal sengaja tidak ikut dalam diagram ini: Alacritty memakai tema
statis Gruvbox (`themes/gruvbox.toml`) yang tidak dirender matugen.

---

## Struktur repo

```
.
├── install.sh                    # instalasi otomatis penuh
├── uninstall.sh                  # copot file rice (paket tidak dihapus)
├── bootstrap.sh                  # pasang file $HOME atau setup sistem
├── packages/
│   ├── rice.txt                  # paket inti
│   ├── apps.txt                  # aplikasi GUI opsional
│   ├── aur.txt                   # aplikasi AUR opsional
│   └── install-packages.sh
├── system/
│   └── setup-system.sh           # grup, SDDM, service, fish (sudo)
├── home/
│   ├── .config/                  # niri, Waybar, matugen, Alacritty, fuzzel,
│   │                             # swaync, deck, swaylock, GTK, Qt, fish, fastfetch, systemd user
│   ├── .local/bin/               # skrip runtime rice (termasuk wrapper DECK)
│   └── .local/share/
│       ├── rice/                 # aplikasi DECK (dashboard.py)
│       └── rice-greeter/     # tema SDDM + font + OFL
├── tests/
│   ├── validate.sh
│   └── fixtures/                 # output niri untuk tes layout
├── docs/
│   ├── INSTALL.md
│   ├── CONFIG.md
│   ├── SDDM.md
│   ├── TROUBLESHOOTING.md
│   ├── OPTIONAL.md
│   ├── id/                       # terjemahan Indonesia dari docs di atas
│   └── screenshots/
├── README.id.md                  # README Bahasa Indonesia
├── CHANGELOG.md
├── THIRD_PARTY_NOTICES.md
└── LICENSE
```

---

## Service systemd user

Unit berikut di-enable installer di mesin baru. `swaybg` dan
`rice-first-run` distart eksplisit dari `autostart.kdl` niri; Waybar dan
swaync di-spawn langsung dari niri. 

| Unit | Fungsi |
|---|---|
| `swaybg.service` | daemon wallpaper |
| `rice-first-run.service` | first-run + adaptasi layout monitor setiap login |
| `wallpaper-rotate.timer` | rotasi wallpaper harian |

Waybar (bar), swaync (notifikasi), dan service lain yang dijalankan niri saat startup: `swayosd-server`,
`polkit-gnome`, `swayidle`, dan `wl-paste` untuk cliphist.

---

## Keybind penting

| Keybind | Aksi |
|---|---|
| `Mod+Ctrl+Return` | launcher (fuzzel) |
| `Mod+Return` | terminal (Alacritty) |
| `Mod+Shift+W` | pilih wallpaper |
| `Mod+Ctrl+W` | wallpaper berikutnya |
| `Mod+Shift+M` | mode hemat memori |
| `Mod+Ctrl+M` | status memori |
| `Mod+Alt+L` | lock screen |
| `Mod+Alt+K` | menu perintah (rice-menu) |
| `Mod+D` | DECK dashboard sesaat (`Esc` tutup, `1`–`6` aksi) |
| `Mod+B` | browser (firefox) |
| `Mod+V` | riwayat clipboard |

Daftar lengkap ada di `home/.config/niri/cfg/keybinds.kdl`.

---

## Dokumentasi

- [Instalasi dan pemasangan manual](docs/id/INSTALL.md)
- [Konfigurasi, palet, service, dan layout monitor](docs/id/CONFIG.md)
- [Model keamanan dan perawatan tema SDDM](docs/id/SDDM.md)
- [Troubleshooting](docs/id/TROUBLESHOOTING.md)
- [Aplikasi dan tool opsional](docs/id/OPTIONAL.md)
- [Catatan perubahan](CHANGELOG.md)

---

## Catatan

- Tool lama seperti `ns`, `nocatoo`, `noctoprevi`, `archpurge`, `fixwall`,
  helper palet lama, dan `rice-display-setup` tidak termasuk rice ini
  (palet kini dari `palette-generate`/matugen). Kalau masih dipakai, pasang
  dan rawat terpisah — lihat [docs/OPTIONAL.md](docs/id/OPTIONAL.md).
- Wallpaper berganti otomatis tiap hari pukul 07:00 lewat
  `wallpaper-rotate.timer`; matikan timer itu bila ingin wallpaper tetap.
- `systemd-oomd` di-enable installer sebagai pagar OOM. Preset CachyOS
  adalah `disabled`, jadi jangan diasumsikan aktif hanya karena memakai
  CachyOS — terutama penting di RAM 8 GB.
- Diuji pada niri 26.04, Waybar 0.16, matugen 4.2, SDDM 0.21, dan fish 4.9 di CachyOS.
  `./install.sh` tetap menjalankan `niri validate` dan pemeriksaan
  config lain supaya ketahuan kalau versi baru berubah.

---

## Lisensi

Kode dan konfigurasi repo ini: MIT — lihat [LICENSE](LICENSE).

Plugin pihak ketiga, font DotGothic16, dan komponen lain punya lisensi
masing-masing. Lihat [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).
