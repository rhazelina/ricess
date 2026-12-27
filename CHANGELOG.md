# Changelog

Format mengikuti [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).
Versi memakai [Semantic Versioning](https://semver.org/).

> Entries before 2.15.0 are written in Indonesian (historical record).
> Newer entries are in English; the Indonesian changelog is not maintained separately.

---

## [2.15.2] — 2026-12-15

### Fixed

- Waybar network module now uses `rfkill: true` with an explicit
  `format-disabled` ("wifi off", dimmed via `#network.disabled`) so
  the indicator stays visible when Wi-Fi is toggled off instead of
  disappearing entirely.

---

## [2.19.3] — 2026-12-27

### Added

- Two-way phone transfers from DECK: `device-usb copy-to <path>` /
  `copy-from <path>` (to the phone's `Download/`, from it into
  `~/Downloads/HP-YYYYMMDD/`). LINK zone gains **Ke HP** (native file
  chooser) and **Dari HP** (opens the phone folder) buttons, the USB
  row shows the detected device name with a connected state, and
  `device-usb status` is now fast (no `mtp-detect` when a GVFS mount
  already exists). Verified live against a connected realme phone:
  status 0.05s, copy-to lands in the phone's Download, copy-from
  retrieves folders.

---

## [2.19.2] — 2026-12-27

### Added

- USB phone support: new `device-usb` script (status/open/eject)
  opens detected phones via GVFS/MTP or storage at its mount point —
  no sudo, no manual mounting. DECK's LINK zone gains a USB status
  row and a **Perangkat** button; `rice-menu` gains the same entry.
  `gvfs` joins the core package list in `packages/rice.txt`.

---

## [2.19.1] — 2026-12-26

### Changed

- DECK LINK zone caches the last known Bluetooth battery percentage
  per device (MAC) in `~/.cache/deck-bt-battery.json`; when a device
  disconnects it shows the cached value marked "(terakhir)" instead
  of a bare disconnected state. When no device was ever connected,
  behavior is unchanged.
- Validator strengthened: shipped files must also be deployed under
  `$HOME` on the machine running the repo, `portals.conf` must parse
  with a `preferred` section, and the three autostart overrides must
  keep `Hidden=true`.
- CONFIG (EN/ID) now documents the `waybar-mpris` polling rhythm:
  long sleep without polling when nothing plays, 0.4s ticks while a
  long title scrolls.

---

## [2.19.0] — 2026-12-26

### Changed

- Waybar is now a user systemd service (`waybar.service`,
  `Restart=on-failure`, wanted by graphical-session.target) instead of
  a `sleep 2; exec waybar` spawn in niri autostart — the spawn path
  silently lost the bar twice. `rice-doctor` now starts the unit
  itself when the process is missing, and lists the unit among the
  checked user services.

---

## [2.18.1] — 2026-12-21

### Fixed

- Vesktop panel symmetry: the upstream midnight foundation strips the
  center page (tabBody) borderless, so the Friends/Active Now panels
  rendered frameless against the framed sidebar. A rice-local
  override now gives tabBody the same gap/border/radius treatment,
  and the guild-list size variables Discord no longer defines are
  pinned locally (avatar 48px, padding 12px, sidebar 240px) so the
  small-user-panel math resolves consistently.

---

## [2.18.0] — 2026-12-21

### Changed

- The Vesktop theme is restructured proper: the midnight-discord
  foundation (MIT, refact0r — panel separation, top-bar, chatbar,
  user-panel, dms-button, window-controls, transparency/blur,
  animations, background-image) now underpins our system24 layer,
  adapted with attribution. All colors still come from matugen
  tokens, fonts are local Meslo (no external imports), unrounding
  stays off (16px desktop radius), panel labels / ascii titles /
  spotify bar stay on. Font declarations are pinned to Meslo so
  Discord's internal font variables follow. THIRD_PARTY_NOTICES now
  credits both upstream themes.

---

## [2.17.1] — 2026-12-21

### Fixed

- Vesktop theme: 70 matugen tokens in `vesktop.css.tpl` had lost one
  brace during assembly (`{colors.…}` instead of `{{colors.…}}`), so
  the rendered theme contained literal broken values and every color
  fell back to Discord defaults. All tokens restored; the six
  8-digit hex-alpha values were converted to valid `color-mix()`.

---

## [2.17.0] — 2026-12-21

### Changed

- The Vesktop theme is now a proper adaptation of system24 (MIT,
  refact0r): the upstream component modules (panel labels, ascii
  titles/loader, spotify bar, unrounding mechanics, status-color
  bridge) are adapted into our matugen template with palette tokens,
  local Meslo font faces, and no external imports. Rice defaults:
  unrounding off (16px desktop radius kept), panel labels / ascii
  titles / spotify bar on. Known issue: Discord's current class
  hashes have drifted from upstream's, so panel labels may not render
  until selectors are refreshed.

---

## [2.16.3] — 2026-12-21

### Changed

- Vesktop theme deepened: every system24 color ramp now steps through
  neighboring palette tokens (container → base → on-container) instead
  of one flat hue, text/background scales gained real depth, semantic
  status colors are honored (online/intent colors), and Discord's own
  variables (selected state, channel textarea, info) were aligned.
  Radius tokens (12/16px) matching the desktop window language were
  added.

---

## [2.16.2] — 2026-12-20

### Changed

- The Waybar clock now shows the date next to the time
  (`HH:MM · Sun, 20 Dec 2026` in the system locale). The two
  placeholders are merged into one strftime pattern — Waybar's clock
  accepts a single `{:%…}` placeholder per format. Calendar
  tooltip on hover is unchanged.

---

## [2.16.1] — 2026-12-15

### Changed

- The Waybar media module is now `custom/mpris` driven by the
  `waybar-mpris` script: long titles marquee slowly inside a fixed
  24-column window (hold at both ends, full text in the tooltip),
  short titles stay static, and the module sleeps without polling
  while nothing is playing. This replaces the old static
  16-character truncation of the built-in `mpris` module.

---

## [2.16.0] — 2026-12-15

### Added

- Wallpaper rotation modes via the new `wallpaper-mode` script and
  `~/.local/state/wallpaper.mode` state: `pinned` (permanent lock;
  manual picks move the pin), `daily` (07:00, previous behavior),
  `timebased` (Dawn/Day/Dusk/Night slots matched from filenames), and
  `random` (hourly). The timer now fires hourly into
  `wallpaper-rotate --scheduled`, which applies the mode. The Waybar
  wallpaper icon shows the active mode (right-click cycles), DECK's
  LINK zone gains a mode row + Mode button, and `rice-menu` gains a
  mode entry.

---

## [2.15.1] — 2026-12-15

### Changed

- Session slimming: geoclue demo agent and limine notification autostarts
  ship as `Hidden=true` overrides in `home/.config/autostart/`; portal
  backends now prefer `wlr;gtk` via a shipped `portals.conf` (GNOME portal
  masked on the development machine). `playerctld` and at-spi are masked
  locally. Personal watcher services were stopped and disabled; MariaDB
  is disabled by default on the development machine (manual start only,
  ~200 MB idle saved). Media keys and Waybar mpris were verified to work
  without `playerctld`, and the GTK file chooser works on the gtk portal.

---

## [2.15.0] — 2026-12-15

### Added

- Full English documentation: `README.md` and `docs/*.md` are now in
  English as the primary versions, with the Indonesian texts preserved
  as `README.id.md` and `docs/id/*.md`. `THIRD_PARTY_NOTICES.md` is in
  English. The validator now also checks that the Indonesian copies
  exist. Historical changelog entries stay in Indonesian.

---

## [2.14.0] — 2026-12-15

### Berubah

- Perapihan repo: `packages/explicit.txt` (snapshot paket pribadi
  mesin pengembang) dihapus beserta mode `--reference` di
  `install-packages.sh` dan semua referensinya; template matugen
  Alacritty yang sudah mati dihapus (terminal memang statis
  Gruvbox); `control-center` dipensiunkan (script, keybind
  `Mod+Shift+C`, dan referensi docs) karena DECK + `rice-menu`
  sudah menanggung peranannya — header `rice-menu` kini menyebut
  dirinya command palette, bukan pengganti dashboard.
- Gerbang anti-regresi baru di validator: tidak boleh ada nama
  lama (`noctalia`/`mako`) di kode/config aktif, dan
  `explicit.txt` tidak boleh kembali ke repo. Docs prosa masih
  boleh menyebut nama legacy secara historis di section Pilih
  versi dan arsip.
- README section Pilih versi kini juga menautkan GitHub Releases
  (dibuat manual oleh maintainer per tag interface).

---

## [2.13.2] — 2026-12-15

### Ditambahkan

- README mendapat section “Pilih versi”: interface terkini
  (Waybar + DECK di `main`) berdampingan dengan interface legacy
  Noctalia yang dibekukan di tag `v1.1.0` — lengkap dengan screenshot
  dari tree tag tersebut, tautan jelajah, tarball/zip, dan peringatan
  untuk tidak mencampur config antarversi. INSTALL.md mendapat
  sub-bab pemasangan versi legacy. Repo tetap satu `main` yang clean;
  legacy tidak perlu dirawat sebagai branch/folder duplikat.

---

## [2.13.1] — 2026-12-15

### Diperbaiki

- Screenshot README disegarkan dari terminal live: `terminal.webp`
  kini tangkapan fastfetch terkini (swatch Gruvbox statis, bukan
  palet matugen lama) dan `sddm.webp` memakai greeter `rice`
  test-mode dengan palet aktif. Caption terminal dan tabel keybind
  diselaraskan (swatch statis; shortcut `Esc`/`1`–`6` DECK).
- CONFIG mendapat sub-bab layout bar 48px: cluster tray permanen,
  backlight ikon-only, dan catatan selector grup Waybar 0.16
  (`#tray-drawer`/`#info`, bukan `#group-*`).

---

## [2.13.0] — 2026-12-15

### Berubah

- Versi clean tanpa nama Noctalia: semua path dan nama tema diganti
  `noctalia-*` → `rice-*` — state token (`~/.local/state/rice`),
  palet (`~/.config/rice/palettes`), grup `rice-greeter`, tema SDDM
  `rice` di `/var/lib/rice-greeter/themes/rice`, output matugen
  (`rice.css`, `rice.kdl`, `rice.conf`, `rice.theme`), dan direktori
  sumber tema greeter. Migrasi live diverifikasi: palette-generate
  menulis semua nama baru, greeter baru lolos test-mode, dan
  `/etc/sddm.conf.d/20-theme.conf` kini `Current=rice`. Deploy lama
  di `/var/lib/noctalia-greeter` sengaja dibiarkan sebagai cadangan
  rollback; grup lamanya juga masih ada sampai login ulang.
- Sisa mako dihapus dari repo: unit `mako.service`, config mako,
  dan template matugen mako (swaync adalah satu-satunya daemon
  notifikasi). `packages/rice.txt` kini swaync +
  swaylock-effects + gtk4/python-gobject.
- Script yang masih memanggil binary shell lama dibersihkan:
  `control-center` kini memakai `palette-generate` dan reload
  Waybar via SIGUSR2; `mem-mode` tidak lagi memanggil desktop
  widgets shell lama.
- CI tidak lagi memasang paket shell lama.

---

## [2.12.1] — 2026-12-15

### Diperbaiki

- Screenshot DECK di README dihapus dari repo publik **termasuk
  seluruh history Git** (file `docs/screenshots/deck.webp` di-purge
  dari semua commit dan tag): tangkapan itu memperlihatkan jendela
  WhatsApp pribadi di belakang panel DECK. README kini menjelaskan
  DECK tanpa gambar; pelajaran untuk screenshot berikutnya: tangkap
  hanya panelnya atau di atas wallpaper kosong.
- `launcher.webp` diperbarui ke tangkapan terkini (bar 48px).

---

## [2.12.0] — 2026-12-15

### Diperbaiki

- Dokumentasi diaudit menyeluruh terhadap kondisi live dan klaim
  yang menyesatkan diperbaiki: README & CONFIG tidak lagi menyebut
  mako sebagai notifikasi aktif (yang dipakai swaync), template
  Alacritty yang ikut palet (terminal kini statis Gruvbox, swatch
  fastfetch ikut statis), opsi installer `--reset-noctalia-state`
  yang tidak ada, perintah reload/service Noctalia yang sudah tidak
  dipakai, dan jalur template btop yang salah. Penomoran section
  CONFIG yang loncat (5 hilang) dirapikan. DECK (`Mod+D`) kini
  terdokumentasi di README dan CONFIG.
- `packages/rice.txt`: `mako` → `swaync`, `swaylock` →
  `swaylock-effects` (repo CachyOS), ditambah `gtk4` +
  `python-gobject` untuk DECK — sebelumnya installer mesin baru
  akan memasang stack notifikasi/lock yang berbeda dari mesin
  pengembangan.
- Screenshot README diperbarui: `desktop.webp` adalah tangkapan
  terkini (bar 48px + cluster tray), `notification.webp` (era mako)
  diganti `deck.webp` (dashboard DECK).

---

## [2.11.0] — 2026-12-15

### Diperbaiki

- Bug CPU DECK selalu 100%: field idle yang dibaca adalah `iowait`,
  diperbaiki ke field `idle` yang benar di `/proc/stat`.
- Glyph Media yang terbaca "88" diganti ikon simbolik tema
  (`audio-x-generic-symbolic`); seek-bar disembunyikan saat durasi
  tidak diketahui (stream radio/video).
- Proses terberat kini diagregasi per aplikasi (RSS dijumlahkan per
  nama proses) sehingga tidak ada baris duplikat.
- Zona LINK mendapat baris alamat IP (nmcli) dan label sisa waktu
  yang selalu terisi; UPDATE mendapat ringkasan "Menampilkan 5
  dari N"; NOTIFIKASI mendapat baris petunjuk panel.
- Sparkline menjadi area chart dengan legenda menempel; kontrol
  Media rata dasar zona; pill hari ini selebar sel kalender;
  baris kalender kosong tidak lagi dialokasikan; celah ikon-suhu
  chip cuaca diperlebar.

---

## [2.10.0] — 2026-12-15

### Berubah

- Tray drawer Waybar di-redesign struktural: drawer hover diganti
  cluster pill permanen (Bluetooth, nightlight, idle, tray selalu
  terlihat dalam satu pill). Percobaan expand-terakhir + 
  `always-visible-class` terbukti tidak bekerja di Waybar 0.16
  (modul pertama selalu menjadi leader).
- **Perbaikan akar masalah spacing**: selector grup yang benar di
  Waybar 0.16 adalah `#tray-drawer` dan `#info`, bukan `#group-*` —
  semua style grup (padding, margin, latar) sebelumnya tidak pernah
  diterapkan, termasuk pada drawer lama. Selector diperbaiki
  sekalian di grup info (weather/updates).
- DECK zona UPDATE: lima baris paket dengan versi target
  (`paket → versi`) dan tombol "Jalankan update" rata kiri.
- DECK zona NOTIFIKASI: baris inhibitor aktif (`swaync-client -In`)
  di antara badge DND dan tombol aksi.
- Kalender DECK dirapatkan (padding sel 3 → 2px, row spacing 4 → 2)
  agar strip bawah seimbang.

---

## [2.9.0] — 2026-12-15

### Berubah

- DECK dipoles berdasarkan screenshot pengguna: chip cuaca dan
  notifikasi di header kini kotak sejajar-tengah dengan ikon besar
  (cuaca 26px + suhu bold; lonceng + jumlah), tidak lagi tertarik
  tinggi mengikuti jam.
- Kalender DECK menjadi grid sel sungguhan: judul bulan di tengah,
  header hari kerja, akhir pekan berwarna tertiary, dan hari ini
  dengan pill primary.
- Zona yang sebelumnya kosong kini terisi: VITALS mendapat legenda
  sparkline dan daftar 3 proses terberat; LINK mendapat sisa waktu
  baterai (upower) dan tombolnya rata bawah; UPDATE menampilkan
  3 nama paket pertama dan tombol "Jalankan update"; NOTIFIKASI
  mendapat glyph besar, badge status DND, serta tombol Panel,
  Toggle DND, dan Bersihkan (swaync-client). Media tetap menjadi
  zona referensi kepadatan isinya.
- Tinggi panel disesuaikan (700px, posisi floating y=190) dan
  konten dirapatkan agar rail aksi selalu terlihat penuh di layar.

---

## [2.8.2] — 2026-12-15

### Diperbaiki

- Spacing isi tray drawer terlalu rapat: padding tiap item drawer
  10 → 18px (termasuk tombol expand), padding kanan grup 20 → 28px
  agar ikon tray tidak mepet tepi bar, dan spacing antar-ikon tray
  12 → 16px.

---

## [2.8.1] — 2026-12-15

### Diperbaiki

- Ikon di dalam tray drawer terlalu kecil untuk bar 48px: `icon-size`
  tray 17 → 24px, spacing 10 → 12px, dan glyph Bluetooth/nightlight/
  idle/expand dinaikkan ke 24px (glyph FA di Meslo berukuran optik
  ±65% dari font-size) agar sebanding dengan ikon tray.

---

## [2.8.0] — 2026-12-15

### Berubah

- Relayout Waybar skala 48 cluster: tinggi bar 40 → 48px, margin atas
  10 → 14px dan samping 40 → 48px, spacing global 6 → 10px.
- Skala style diseragamkan: font dasar 13 → 14px, padding modul teks
  seragam 8×11px, ikon-only 17px (wifi 18px), jam 15px bold.
- Workspace: target klik membesar ke ±32×30px dengan angka yang
  selalu center di pill fokus.
- Celah antar-cluster dibuat lebih lega (setelah grup info dan
  sebelum tray drawer) sementara ritme dalam cluster tetap teratur.
- Backlight kini ikon-only (persen kecerahan pindah ke tooltip)
  untuk mengurangi kesan penuh di cluster kanan.

---

## [2.7.0] — 2026-12-15

### Ditambahkan

- **DECK**: dashboard sesaat yang dipanggil dengan `Mod+D` — window
  GTK4 floating yang muncul di output terfokus, lalu mati total saat
  ditutup (idle RAM 0, tanpa daemon). Berbeda dari widget persisten
  ala Noctalia/eww sebelumnya.
- Zona DECK: media (playerctl + seek), vitals (CPU/RAM live dengan
  sparkline riwayat 60 sampel selama terbuka, proses terberat),
  koneksi (WiFi SSID/sinyal, Bluetooth terhubung + baterai, baterai
  laptop), kalender mini, jumlah update dari cache bersama, jumlah
  notifikasi + status DND, dan rail aksi (wallpaper berikutnya,
  nightlight, caffeine/idle, mode hemat, lock, menu daya).
- Varian per-output: HDMI memakai mode "Stage" (jam dan media lebih
  besar), eDP memakai mode "Console".
- Palet DECK berasal dari matugen seperti app lain: template
  `deck-colors.css.tpl` + entri `templates.deck`, output
  `~/.config/deck/colors.css`.
- Navigasi keyboard `Esc` untuk menutup dan `1`–`6` untuk rail aksi;
  window-rule niri membuat DECK selalu floating di tengah dengan
  blur latar.

### Catatan implementasi

- Jalur layer-shell (wlr-layer-shell via PyGObject) terbukti tidak
  termap di sesi ini — termasuk pada tes minimal `gtk4-layer-shell`
  dan binary demo resminya — sehingga DECK memakai window floating
  biasa sesuai fallback yang direncanakan.

---

## [2.6.0] — 2026-12-15

### Berubah

- Waybar dirapikan dua tahap: CPU+RAM digabung satu pill
  `custom/sysinfo`; Bluetooth, nightlight, dan idle dipindah ke tray
  drawer; judul mpris dipersingkat dan disembunyikan saat berhenti.
- Redesign datar: satu permukaan bar tanpa pill per-modul, aksen warna
  hanya pada state aktif (workspace fokus, baterai rendah, DND,
  update tersedia).
- Set ikon diseragamkan ke Font Awesome 4 di Meslo Nerd Font (roket
  launcher, gambar wallpaper, daya, bel, wifi, volume, bohlam
  brightness, unduh untuk updates, kopi idle, bulan nightlight, dan
  chevron drawer) — semua glyph diverifikasi ada di font sebelum
  dipakai. Ikon baterai MDI dipertahankan karena terbaca solid di
  ukuran kecil.
- Workspace kini ditampilkan sebagai angka 1–9: angka redup untuk
  workspace kosong, aksen lembut untuk workspace terlihat di output
  lain, dan pill primary solid khusus workspace fokus.
- `waybar-updates` kini memakai cache bersama 10 menit + flock,
  sehingga kedua instance Waybar tidak lagi menjalankan
  `checkupdates` serentak dengan hasil berbeda antar-monitor.

---

## [2.4.0] — 2026-12-12

### Ditambahkan

- Menu popup Waybar via fuzzel (adaptasi Low-Spec-Niri-Dotfiles): WiFi,
  Bluetooth, dan power menu dengan konfirmasi — menggantikan klik modul
  yang membuka terminal.
- Menu perintah keyboard-first `Mod+ALT+K` (`rice-menu`): monitor,
  workspace, media, screenshot, tampilan, dan sesi.
- Gestures niri: seret jendela ke tepi layar untuk menggulir kolom dan
  berpindah workspace (`dnd-edge-view-scroll`, `dnd-edge-workspace-switch`).
- Indikator Caps Lock di greeter SDDM (QML `keyboard.capsLock`).
- Efek blur lock screen via swaylock-effects (`effect-blur`,
  `effect-scale` di template matugen swaylock).
- Tray drawer Waybar: ikon tray tersembunyi di balik tombol expand.

### Diperbaiki

- Blok `cursor` duplikat di `input.kdl` dihapus (yang aktif di
  `misc.kdl`); `warp-mouse-to-focus` berada di dalam blok `input{}` —
  penempatan yang benar di niri 26.04.
- Status nightlight dibaca dari proses gammastep yang hidup, bukan
  file state (tidak basi melewati reboot).
- Spawn Waybar ditunda dua detik melewati pergantian mode HDMI saat
  boot, dan autostart mulai unit service secara eksplisit.

---

## [2.3.0] — 2026-12-11

### Ditambahkan

- Modul Waybar cuaca (wttr.in, cache 30 menit), updates pacman+AUR
  (interval 15 menit, klik membuka terminal update), dan CPU/RAM native.
- GUI notifikasi swaync: panel riwayat, toggle Do Not Disturb, dan slider
  volume di control center; style dari template matugen `swaync.css`.

### Diubah

- Notifikasi: mako digantikan swaync. Unit mako dinonaktifkan dan tetap
  tersedia sebagai fallback; modul notifikasi Waybar memakai
  `swaync-client -swb` (klik kiri panel, klik kanan DND).

### Diperbaiki

- Config swaync: `timeout` memakai int tunggal (format objek ditolak
  swaync 0.12.7); widget backlight dibuang karena util-nya error di
  0.12.7 (slider kecerahan tetap ada di bar).
- Autostart mulai unit secara eksplisit; spawn Waybar ditunda melewati
  pergantian mode HDMI saat boot.
- Status nightlight dibaca dari proses gammastep yang hidup, bukan file
  state yang bisa basi melewati reboot.

---

## [2.2.0] — 2026-12-11

### Ditambahkan

- Menu popup Waybar via fuzzel (adaptasi Low-Spec-Niri-Dotfiles): WiFi
  (scan/connect/disconnect/saved), Bluetooth (scan/pair/connect/remove),
  dan power menu dengan konfirmasi — menggantikan klik modul yang membuka
  terminal. Tombol Lock memakai `swaylock` langsung.
- Gestures niri: seret jendela ke tepi layar untuk menggulir kolom
  (`dnd-edge-view-scroll`) dan berpindah workspace di overview
  (`dnd-edge-workspace-switch`).

### Diperbaiki

- Blok `cursor` duplikat di `input.kdl` dihapus; yang aktif adalah blok
  di `misc.kdl`. `warp-mouse-to-focus` tetap di dalam blok `input{}`.

---

## [2.1.0] — 2026-12-11

### Ditambahkan

- Tema terminal statis Gruvbox: Alacritty memakai `themes/gruvbox.toml`,
  prompt fish Pure berwarna Gruvbox, dan fastfetch tree-style dengan
  swatch statis. Template matugen Alacritty dinonaktifkan (bisa diaktifkan
  lagi untuk tema dinamis mengikuti wallpaper).
- Modul Waybar `custom/idle` (caffeine: jeda/lanjut swayidle) dan
  `custom/nightlight` (gammastep 4200K).
- Dua monitor eksplisit di `display.kdl`: HDMI-A-1 100 Hz di kiri,
  laptop eDP-1 60 Hz di kanan, skala sama agar kursor menyeberang mulus.
  Keybind `Mod+Alt+Shift+Left/Right` memindahkan workspace antar monitor.
- Cursor: tema `capitaine-cursors` eksplisit dan `warp-mouse-to-focus`.

### Diubah

- Mesin pengembangan mengadopsi model repo: unit `mako`/`swaybg`/
  `rice-first-run` enabled, grup `noctalia-greeter` aktif, tema SDDM
  root-owned terpasang. Terverifikasi pasca-reboot: `rice-doctor`
  0 gagal, 0 warning.
- Hook sinkronisasi warna-kunci fastfetch di `palette-generate` dicabut
  karena tema terminal kini statis.
- Tabel keybind di README/CONFIG sesuai binding asli (launcher
  `Mod+Ctrl+Return`, lock `Mod+Alt+L`).

### Diperbaiki

- Autostart mulai unit secara eksplisit; `graphical-session.target`
  menolak manual start di sistem ini.
- Spawn Waybar ditunda dua detik melewati pergantian mode HDMI saat boot.
- Status nightlight dibaca dari proses gammastep yang hidup (bukan file
  state), jadi tidak basi melewati reboot.

---

## [2.0.0] — 2026-12-11

Migrasi shell: Noctalia digantikan Waybar, palet kini dirender matugen.
Desktop lama tetap bisa dipulihkan dari tag `v1.1.0`.

### Ditambahkan

- Waybar horizontal: workspaces niri, launcher/wallpaper/power, mpris,
  jam+kalender, tray, jaringan, bluetooth, audio, backlight, baterai, dan
  tombol notifikasi (DND mako) — style pill dari `colors.css`.
- `palette-generate`: mesin palet berbasis matugen (`scheme-content`)
  dengan output identik format lama (`theme-tokens.json`,
  `Wallpaper.json`, semua render app, hook fastfetch & swaylock).
- Template matugen untuk GTK3/4, Qt5/6, Alacritty, niri, Waybar, fuzzel,
  mako, swaylock, Vesktop, dan btop.
- Entri galeri README diperbarui dengan screenshot Waybar/WALL.jpg.

### Diubah

- `wallpaper-rotate` memanggil `palette-generate`; `rice-first-run`
  me-render palet lalu meminta Waybar muat ulang (`SIGUSR2`).
- `mem-mode hemat` kini juga menutup Altus dan Spotify bila dipanggil user.
- Installer, `tests/validate.sh`, dan `rice-doctor` memakai Waybar/matugen
  sebagai ganti Noctalia; `systemd-oomd` di-enable installer.
- Launcher Altus (desktop & fish) memakai `--disable-gpu` lewat wrapper
  `altus-launcher` untuk menghemat memori iGPU bersama.

### Dihapus

- Shell Noctalia: bar, desktop widgets, dan semua config/plugin/state-nya
  dari repo (tersimpan di tag `v1.1.0`).
- `noctalia-palette`, `rice-display-setup`, unit `noctalia.service`, tes
  layout widget di validator, dan screenshot `widgets.webp`.
- Keybind toggle/edit desktop widgets (`Mod+Shift+D`, `Mod+Alt+D`).
- Audio visualizer dan clipboard internal Noctalia (sudah di 1.1.0,
  kini ikut hilang bersama shell-nya); cliphist via `Mod+V` tetap jalur
  clipboard satu-satunya.

### Diperbaiki

- Bug format warna 8-digit pada template hasil konversi (mako/swaylock/
  niri kehilangan `#`) — diverifikasi via `makoctl reload` bersih dan
  `niri validate`.
- CPU idle shell: Waybar 0,37% core terukur saat idle (Noctalia
  widgets-sembunyi sebelumnya 1,0%, widgets-tampil 2,1%); niri turun ke
  0,25% tanpa render widget/visualizer.

---

## [1.1.0] — 2026-12-11

Efisiensi desktop, fastfetch retro pixel, font SDDM yang terbaca, dan
dokumentasi yang diselaraskan dengan kondisi live. Screenshot suite diambil
ulang dari wallpaper WALL.jpg.

### Ditambahkan

- Fastfetch retro pixel: logo blok bulan sabit + CACHYOS, kunci modul pendek
  (OS/HOST/KERN/UPTIME/SHELL/WM/TERM/CPU/GPU/MEM/DISK/BATT/LOCALE), warna
  kunci dari aksen palet aktif, dan swatch palet lewat `fastfetch-palette`.
  Alias fish `ff`. Hook di `noctalia-palette` menyinkronkan warna kunci
  setiap ganti wallpaper.
- Galeri "Tampilan" di README: desktop widgets, terminal fastfetch,
  launcher, notifikasi, dan layar login SDDM.
- `system/setup-system.sh` kini meng-enable `systemd-oomd` sebagai pagar
  OOM (preset CachyOS adalah `disabled`).

### Diubah

- SDDM: hierarki font diperbesar berbasis skala responsif
  (`uiScale = tinggi/1080`, dijepit 0.8–1.5) — jam 84→100, tanggal
  15/11→20/14, teks kartu 10–14→12–17, kartu 360→408. Kanji lebih terang,
  tanggal Indonesia memakai `onSurfaceVariant` penuh, tombol reveal sandi
  diberi label "Tampil"/"Sembunyi", label daya dielide agar tidak overflow.
- README, `docs/SDDM.md`, dan `docs/CONFIG.md`: klaim service systemd dan
  keamanan SDDM diselaraskan dengan kondisi live. Installer memasang model
  service + root-owned; mesin pengembangan masih memakai spawn-at-startup
  dan folder tema milik user — dicatat eksplisit sebagai status, bukan
  diklaim sudah bermigrasi.

### Dihapus

- Audio visualizer dari bar dan desktop widget. CPU idle Noctalia terukur
  turun dari ±3,4% menjadi ±1,0% core (widgets sembunyi) dan ±5,3% menjadi
  ±2,1% (widgets tampil).
- Clipboard internal Noctalia (`clipboard_enabled=false`); cliphist lewat
  `Mod+V` adalah satu-satunya jalur riwayat clipboard.
- AnyDesk dicabut total: paket `anydesk-bin` dihapus dari daftar paket,
  service `anydesk.service` dimatikan, autostart entry dihapus dari repo
  dan mesin.

### Diperbaiki

- `tests/validate.sh` hijau penuh (85/85): SC2337 di `control-center`,
  `rice-doctor`, dan `setup-system.sh`; path absolut `wallpaper-picker` di
  config Noctalia diganti nama perintah (PATH sesi sudah memuat
  `~/.local/bin`).
- `noctalia-palette`: versi repo hasil restrukturisasi digabungkan dengan
  hook fastfetch tanpa kehilangan perbaikan mana pun (guard perintah,
  TMPDIR, perbaikan path gambar swaylock).
- `fastfetch-palette` ditulis ulang dalam bash agar lolos validator yang
  mengasumsikan semua file di `~/.local/bin` adalah skrip shell.

### Keamanan

- `systemd-oomd` di-enable installer sebagai pagar OOM untuk RAM 8 GB:
  aplikasi Electron yang menumpuk akan dimatikan secara terkendali sebelum
  sesi membeku.

---

## [1.0.0] — 2026-11-12

Rilis pertama yang self-contained dan bisa dipasang di mesin Arch/CachyOS
baru dengan satu `./install.sh`.

### Ditambahkan

- `install.sh` baru: preflight Arch-only, pemisahan paket inti/apps/AUR,
  bootstrap, wallpaper default, palet, setup sistem, enable service user,
  dan verifikasi akhir.
- `uninstall.sh` untuk mencopot file rice, tema SDDM, dan grup tanpa
  menghapus paket atau data pribadi.
- `packages/apps.txt` dan `packages/aur.txt` sebagai daftar opsional yang
  terpisah dari paket inti.
- `rice-display-setup`: penata layout widget desktop yang membaca
  `niri msg --json outputs` dan mendukung landscape, portrait, 1080p, 1440p,
  serta resolusi lain tanpa nama output hardcoded.
- `rice-first-run`: persiapan login pertama dan adaptasi layout setiap login.
- `rice-doctor`: pemeriksaan cepat config, palet, plugin, service, SDDM, dan
  layanan sistem.
- Systemd user unit: `noctalia.service`, `mako.service`, `swaybg.service`,
  `rice-first-run.service`, `wallpaper-rotate.service`, dan
  `wallpaper-rotate.timer`.
- Enam plugin Noctalia di-vendor di `~/.local/share/noctalia/plugins/`:
  `local/clock`, `local/tasks`, `local/sysinfo`, `local/media-progress`,
  `yocraft/battery-widget` 2.1.0, dan `nightwatch75/todo` 1.2.2.
- Template `btop` agar tema btop mengikuti palet.
- `docs/INSTALL.md`, `docs/CONFIG.md`, `docs/SDDM.md`,
  `docs/TROUBLESHOOTING.md`, dan `docs/OPTIONAL.md`.
- `tests/validate.sh` dengan fixture monitor 1080p, 1440p, dan portrait.
- `LICENSE` (MIT) dan `THIRD_PARTY_NOTICES.md`.
- CI Arch Linux untuk menjalankan validasi repo.

### Diubah

- Repo sekarang menargetkan **Arch Linux dan CachyOS**; distro lain ditolak
  dengan pesan yang jelas.
- `bootstrap.sh` mendukung `--only home|system`, backup otomatis, pembersihan
  state JSON Noctalia lama, dan pembuatan folder runtime.
- `noctalia-palette` menangani path btop/swaylock, file sementara, validasi,
  dan menambahkan baris `image=` ke config swaylock kalau belum ada.
- `wallpaper-rotate` mendukung `--next`, `--prev`, `--random`, `--set`,
  `--current`, `--lock-only`, dan `--dry-run`; sinkron SDDM langsung tanpa
  hook terpisah.
- `control-center` memakai `noctalia-palette`, punya guard perintah, dan
  entri baru untuk doctor/display.
- Config niri tidak lagi memuat output atau path user hardcoded; autostart
  memakai `graphical-session.target`; keybind memakai `spawn-sh` dan
  `$HOME`.
- Alacritty tidak lagi menyimpan warna statis; warna berasal dari template
  Noctalia.
- Fish config memuat config CachyOS hanya kalau ada dan memakai
  `~/.local/bin` tanpa path absolut.
- `packages/rice.txt` diperluas menjadi dependensi inti yang lengkap;
  `packages/explicit.txt` diberi header referensi dan tidak pernah dibaca
  installer.
- `sddm-theme-sync` menulis lewat `cat >` agar owner/mode group-writable
  tidak berubah.
- `system/setup-system.sh` membuat grup `noctalia-greeter`, memasang tema
  root-owned, mengatur dua file group-writable, mendaftarkan tema, dan
  menjalankan sinkron pertama dengan grup yang baru.
- README ditulis ulang dalam bahasa Indonesia dengan alur instalasi, service,
  keybind, struktur repo, dan lisensi yang akurat.

### Dihapus

- `ns`, `nocatoo`, `noctoprevi`, `archpurge`, dan `fixwall` dari inti rice.
  Tool ini bersifat pribadi/eksternal dan didokumentasikan di
  `docs/OPTIONAL.md`.
- `install-sddm-theme` dan `sddm-theme-wallpaper-hook`; fungsinya sudah
  digabung ke `setup-system.sh` dan `sddm-theme-sync`.
- State JSON Noctalia lama (`settings.json`, `plugins.json`, `colors.json`)
  dan `palettes/Monet.json`.
- Autostart `wayvnc`; remote access didokumentasikan sebagai opsional.
- Plugin `polkit-agent` dari Noctalia; `polkit-gnome` menjadi satu-satunya
  agen polkit.
- `docs/CHANGES.md` yang berisi catatan mesin lama; diganti oleh changelog
  ini.

### Diperbaiki

- Layout widget tidak lagi bergantung pada nama output atau resolusi mesin
  pengembang.
- `rice-display-setup` mendukung tipe widget `local/clock:clock` maupun
  `clock`, dan idempoten saat dijalankan berulang.
- Palet dan lock screen tidak lagi memakai path `/home/<user>` hardcoded.
- Sinkron tema SDDM tidak lagi mencoba `chmod` file root-owned dari sesi
  user.
- Service user tidak lagi bergantung pada autostart niri untuk Noctalia,
  mako, swaybg, dan first-run.
- Pemeriksaan grup di installer memakai `getent group`, bukan grup proses
  yang sedang berjalan.

### Keamanan

- Kode tema SDDM (`Main.qml`, metadata, font) root-owned dan tidak bisa
  ditulis dari sesi user.
- Hanya `wallpaper.jpg` dan `theme.conf` yang group-writable lewat grup
  `noctalia-greeter`.
- Background login di-*bake* ke `/var/lib/noctalia-greeter`, bukan dibaca
  dari home user yang bermode `0700`.
- Auto-update plugin dimatikan agar supply chain plugin tidak berubah diam-
  diam.

### Catatan kompatibilitas

Diuji pada:

| Komponen | Versi |
|---|---|
| niri | 26.04 |
| Noctalia | 5.3.0 |
| SDDM | 0.21.0 |
| fish | 4.9.3 |
| CachyOS | rolling, November 2026 |

Noctalia 5 menyimpan override GUI di `~/.local/state/noctalia/settings.toml`.
File itu menang atas config repo. Gunakan `--reset-noctalia-state` kalau ingin
layout repo dipakai di mesin yang sebelumnya sudah memakai Noctalia.

`packages/explicit.txt` adalah snapshot mesin lama dan **bukan** daftar
instalasi. Jangan pasang otomatis.
