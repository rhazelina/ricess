# Instalasi

Panduan ini menjelaskan pemasangan dari nol di **Arch Linux** atau **CachyOS**.
Installer utama adalah `./install.sh`; semua langkah di bawah juga bisa
dijalankan manual per bagian.

---

## 1. Prasyarat

- Arch Linux atau CachyOS yang sudah bisa boot ke TTY.
- User biasa dengan akses `sudo`. **Jangan jalankan installer sebagai root.**
- Koneksi internet.
- `pacman` berfungsi dan keyring sudah diperbarui:

  ```bash
  sudo pacman -Sy archlinux-keyring
  ```

- Ruang disk minimal sekitar 2 GB untuk paket inti dan tema.
- Kalau memakai CachyOS, repo CachyOS boleh aktif; installer memakai `pacman`
  biasa dan tidak peduli repo mana yang menyediakan paket.

Installer menolak distro non-Arch. Pesannya kira-kira:

```
rice ini hanya untuk Arch/CachyOS (terdeteksi: ...)
```

---

## 2. Ambil repo

```bash
git clone git@github.com:rhazelina/nockirice.git ~/.dotfiles
cd ~/.dotfiles
```

Bisa juga memakai HTTPS:

```bash
git clone https://github.com/rhazelina/nockirice.git ~/.dotfiles
```

---

## 3. Jalankan installer

```bash
./install.sh
```

Yang dilakukan, berurutan:

1. **Preflight** — cek Arch-based, bukan root, `pacman`, `sudo`, dan struktur
   repo.
2. **Paket** — tanya dulu sebelum memasang:
   - `packages/rice.txt` — paket inti (wajib);
   - `packages/apps.txt` — aplikasi GUI opsional (default: ya);
   - `packages/aur.txt` — aplikasi AUR opsional (default: tidak).
3. **Dotfiles** — salin isi `home/` ke `$HOME`. File lama dibackup ke
   `~/.dotfiles-backup/<timestamp>/`.
4. **Wallpaper + palet** — pakai wallpaper yang sudah ada, atau buat wallpaper
   default gradien. Lalu buat palet (matugen) dan gambar lock screen.
5. **Sistem** — buat grup `rice-greeter`, pasang tema SDDM root-owned,
   daftarkan tema, enable SDDM/NetworkManager/Bluetooth, set fish sebagai shell.
6. **Service user** — enable `swaybg`, `rice-first-run`, dan timer rotasi
   wallpaper (Waybar & swaync dijalankan spawn dari niri); mask
   `localsearch-3`, enable `systemd-oomd`.
7. **Verifikasi** — cek config niri/Waybar/matugen, palet, font, tema SDDM,
   grup, dan service.

Kalau ada langkah yang gagal, installer berhenti dan menampilkan pesan.
Perbaiki penyebabnya lalu jalankan ulang; installer idempoten.

### Opsi installer

```bash
./install.sh --dry-run                 # simulasi, tidak mengubah apa pun
./install.sh --link                    # symlink dotfiles ke repo
./install.sh --copy                    # salin file (default)
./install.sh --no-packages             # lewati semua paket
./install.sh --no-apps                 # lewati apps.txt
./install.sh --no-aur                  # lewati aur.txt
./install.sh --no-system               # lewati langkah sudo
./install.sh --yes                     # tanpa konfirmasi
```

First-run akan membuat palet dari wallpaper aktif dan merender semua
template dengan `palette-generate` (matugen). Bila sebelumnya memakai
shell desktop lama, pengaturannya tidak lagi dibaca rice ini; file token
di `~/.local/state/rice/` adalah token palet terkini yang dipakai
`sddm-theme-sync`.

---

### Memasang versi legacy (tag `v1.1.0`)

Interface Noctalia dibekukan di tag `v1.1.0` sebagai arsip yang bisa
dilihat dan diunduh sebelum memilih versi. Untuk memasangnya:

```bash
git clone https://github.com/rhazelina/nockirice.git
cd nockirice
git checkout v1.1.0
./install.sh
```

Peringatan:

- Versi ini **tidak dirawat**: tidak ada perbaikan bug atau penyesuaian
  versi baru; teruji pada ekosistem saat tag itu dibuat (lihat README di
  tag tersebut).
- Pasang satu versi utuh. Jangan mencampur file config antarversi —
  path state kedua era berbeda (legacy memakai direktori lamanya,
  terkini memakai direktori `rice`).
- Untuk kembali ke versi terkini: `git checkout main` lalu jalankan
  `./install.sh` lagi.

---

## 4. Pemasangan manual per bagian

Kalau tidak ingin memakai `install.sh`:

```bash
# 1. Paket inti
./packages/install-packages.sh --core

# 2. Aplikasi opsional (opsional)
./packages/install-packages.sh --apps

# 3. Dotfiles ke $HOME
./bootstrap.sh --copy

# 4. Setup sistem (sudo)
./system/setup-system.sh

# 5. Palet dari wallpaper aktif
palette-generate

# 6. Service user
systemctl --user daemon-reload
systemctl --user enable --now swaybg.service \
    rice-first-run.service wallpaper-rotate.timer
```

Urutannya penting: `bootstrap.sh` harus jalan sebelum `setup-system.sh` karena
`setup-system.sh` memanggil `$HOME/.local/bin/sddm-theme-sync` dan menyalin
tema dari `home/.local/share/rice-greeter/theme` di repo.

Untuk mengedit dotfiles langsung dari repo, pakai `--link`:

```bash
./bootstrap.sh --link
```

Dengan mode ini, file di `$HOME` menjadi symlink ke repo. Jangan pakai `--link`
kalau repo akan dihapus atau dipindah.

---

## 5. Login pertama

Setelah installer selesai:

1. Logout dari sesi saat ini.
2. Login lewat SDDM. Pilih sesi **niri**.
3. `rice-first-run.service` akan:
   - membuat palet dari wallpaper;
   - merender template;
   - menyinkronkan tema SDDM;
   - membuat gambar lock screen.

Cek hasilnya:

```bash
rice-doctor
```

Kalau ada yang gagal, lihat [TROUBLESHOOTING.md](TROUBLESHOOTING.md).

---

## 6. Verifikasi

Perintah cepat:

```bash
# Config
niri validate -c ~/.config/niri/config.kdl
python3 -c "import tomllib; tomllib.load(open('$HOME/.config/matugen/config.toml','rb'))"

# Service & bar
systemctl --user status swaybg.service
pgrep -x waybar

# Palet dan wallpaper
cat ~/.local/state/wallpaper.current
ls -l ~/.config/rice/palettes/Wallpaper.json

# Tema SDDM
stat -c '%U:%G %a %n' \
  /var/lib/rice-greeter/themes/rice/Main.qml \
  /var/lib/rice-greeter/themes/rice/wallpaper.jpg \
  /var/lib/rice-greeter/themes/rice/theme.conf

# Uji layar login tanpa reboot
timeout 8 sddm-greeter --test-mode \
  --theme /var/lib/rice-greeter/themes/rice
```

Hasil permission yang benar:

```
root:root               644  .../Main.qml
root:rice-greeter   664  .../wallpaper.jpg
root:rice-greeter   664  .../theme.conf
```

---

## 7. Tes di VM

Sebelum memakai mesin utama, disarankan tes di VM Arch/CachyOS bersih:

1. Install Arch minimal (tanpa desktop environment).
2. Buat user biasa dengan `sudo`.
3. Clone repo dan jalankan `./install.sh --yes`.
4. Reboot.
5. Login ke niri, jalankan `rice-doctor`, lalu uji:
   - ganti wallpaper;
   - lock screen;
   - logout ke SDDM;
   - buka terminal, launcher, notifikasi;
   - cabut/pasang monitor eksternal, lalu logout-login lagi.

Installer tidak mempartisi disk dan tidak menyentuh bootloader. Yang diubah di
sistem hanya: grup, tema SDDM, `/etc/sddm.conf.d/20-theme.conf`, default target
`graphical.target`, enable SDDM/NetworkManager/Bluetooth, shell user, dan mask
`localsearch-3.service` untuk user.

---

## 8. Update

```bash
cd ~/.dotfiles
git pull
./install.sh --no-packages
```

Untuk memasang ulang config dari repo (termasuk Waybar & matugen):

```bash
./install.sh --no-packages
```

File lama tetap dibackup ke `~/.dotfiles-backup/` oleh bootstrap.

---

## 9. Uninstall

```bash
./uninstall.sh
```

Yang dilakukan:

- disable service user rice;
- backup lalu hapus file yang dilacak repo dari `$HOME`;
- hapus tema SDDM dan `/etc/sddm.conf.d/20-theme.conf`;
- keluarkan user dari grup `rice-greeter`.

Paket **tidak** dihapus. State di `~/.local/state/rice/` (token palet)
dan wallpaper juga dibiarkan supaya bisa kembali tanpa kehilangan data. Untuk melewatkan langkah sistem:

```bash
./uninstall.sh --keep-system
```

---

## 10. Ringkasan perintah

| Perintah | Fungsi |
|---|---|
| `./install.sh` | instalasi penuh |
| `./install.sh --dry-run` | simulasi |
| `./bootstrap.sh --copy` | pasang dotfiles saja |
| `./bootstrap.sh --link` | symlink dotfiles |
| `./system/setup-system.sh` | setup sistem saja |
| `./packages/install-packages.sh --core` | paket inti saja |
| `./packages/install-packages.sh --apps` | aplikasi opsional |
| `./packages/install-packages.sh --aur` | paket AUR opsional |
| `palette-generate` | buat palet dari wallpaper aktif |
| `wallpaper-rotate --next` | ganti wallpaper |
| `rice-doctor` | cek kesehatan rice |
| `./tests/validate.sh` | jalankan semua tes repo |
| `./uninstall.sh` | copot rice |
