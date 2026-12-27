#!/usr/bin/env python3
"""DECK — dashboard sesaat rice ini.

Window floating GTK4 yang dipanggil lewat Mod+D: dibuka, dipantau,
dipakai beraksi, lalu ditutup — prosesnya mati total sehingga idle
RAM 0. Semua data diambil dari script rice yang sudah ada
(playerctl, waybar-weather/updates, swaync-client one-shot, nmcli,
bluetoothctl, /proc, /sys) dan semua aksi memakai script yang sama.
Tidak ada daemon, tidak ada polling saat tertutup.
"""

import calendar as calendar_mod
import datetime
import fcntl
import json
import os
import pathlib
import re
import subprocess
import sys

import gi

gi.require_version("Gtk", "4.0")
gi.require_version("Gdk", "4.0")
from gi.repository import Gdk, GLib, Gtk  # noqa: E402

HOME = pathlib.Path.home()
BIN = HOME / ".local" / "bin"
ENV = dict(os.environ)
ENV["PATH"] = f"{BIN}:{ENV.get('PATH', '')}"

# FontAwesome 4 di Meslo Nerd Font (glyph terverifikasi ada di font).
I_MUSIC = chr(0xF001)
I_PREV = chr(0xF048)
I_PLAY = chr(0xF04B)
I_PAUSE = chr(0xF04C)
I_NEXT = chr(0xF051)
I_BELL = chr(0xF0F3)
I_BELL_OFF = chr(0xF0A2)
I_WIFI = chr(0xF1EB)
I_BT = chr(0xF294)
I_BATT = chr(0xF240)
I_DOWNLOAD = chr(0xF019)
I_CHECK = chr(0xF00C)
I_IMAGE = chr(0xF03E)
I_MOON = chr(0xF186)
I_COFFEE = chr(0xF0F4)
I_GAUGE = chr(0xF0E4)
I_LOCK = chr(0xF023)
I_MENU = chr(0xF0C9)
I_POWER = chr(0xF011)
I_USB = chr(0xF0C1)
I_SUN = chr(0xF185)
I_GLOBE = chr(0xF0AC)

WEEKDAY_ID = ["Senin", "Selasa", "Rabu", "Kamis", "Jumat", "Sabtu", "Minggu"]
MONTH_ID = [
    "Januari", "Februari", "Maret", "April", "Mei", "Juni",
    "Juli", "Agustus", "September", "Oktober", "November", "Desember",
]


def run(cmd, timeout=3):
    try:
        return subprocess.run(
            cmd, capture_output=True, text=True, timeout=timeout, env=ENV
        ).stdout.strip()
    except Exception:
        return ""


def spawn_detached(cmd):
    try:
        subprocess.Popen(
            cmd, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL,
            env=ENV, start_new_session=True,
        )
    except Exception:
        pass


def fmt_time(us):
    if not us:
        return "--:--"
    total = int(us) // 1_000_000
    h, rem = divmod(total, 3600)
    m, s = divmod(rem, 60)
    return f"{h}:{m:02d}:{s:02d}" if h else f"{m}:{s:02d}"


def read_cpu_stat():
    try:
        for line in pathlib.Path("/proc/stat").read_text().splitlines():
            if line.startswith("cpu "):
                parts = [int(x) for x in line.split()[1:9]]
                return sum(parts), parts[3]
    except Exception:
        pass
    return 0, 0


def read_mem():
    total = avail = 0
    try:
        for line in pathlib.Path("/proc/meminfo").read_text().splitlines():
            key, _, rest = line.partition(":")
            val = int(rest.split()[0])
            if key == "MemTotal":
                total = val
            elif key == "MemAvailable":
                avail = val
    except Exception:
        pass
    pct = round((total - avail) * 100 / total) if total else 0
    used_gib = (total - avail) / 1048576 if total else 0
    return pct, used_gib


def parse_palette_colors():
    """Ambil hex primary/tertiary dari colors.css matugen untuk sparkline."""
    colors = {"primary": (0.74, 0.77, 0.93), "tertiary": (0.87, 0.73, 0.87)}
    try:
        text = (HOME / ".config/deck/colors.css").read_text()
        for name in colors:
            m = re.search(rf"@define-color {name} #([0-9a-fA-F]{{6}})", text)
            if m:
                h = m.group(1)
                colors[name] = tuple(int(h[i:i + 2], 16) / 255 for i in (0, 2, 4))
    except Exception:
        pass
    return colors


class Deck(Gtk.Application):
    def __init__(self):
        super().__init__(application_id="dev.rice.deck")
        self.win = None
        self.prev_cpu = None
        self.cpu_buf = []
        self.ram_buf = []
        self.player_name = ""
        self.length_us = 0
        self.position_us = 0
        self.tick_count = 0
        self.palette = parse_palette_colors()

    # ---------------------------------------------------------- window
    def do_activate(self):
        if self.win is not None:
            self.win.present()
            return

        output = self._focused_output_name()
        win = Gtk.ApplicationWindow(application=self, title="DECK")
        self.win = win
        win.set_default_size(1180, 700)

        # DECK adalah window floating biasa (rule di rules.kdl): muncul
        # di workspace/output terfokus dengan fokus keyboard alami.
        # Layer-shell via PyGObject terbukti tidak termap di sesi ini
        # (tes minimal gtk4-layer-shell pun tak terlihat), jadi jalur
        # floating adalah implementasi resminya.

        css = Gtk.CssProvider()
        css.load_from_path(str(HOME / ".config/deck/style.css"))
        Gtk.StyleContext.add_provider_for_display(
            Gdk.Display.get_default(), css,
            Gtk.STYLE_PROVIDER_PRIORITY_APPLICATION,
        )

        panel = Gtk.Box(orientation=Gtk.Orientation.VERTICAL, spacing=14)
        panel.set_size_request(1180, 700)
        panel.set_halign(Gtk.Align.CENTER)
        panel.set_valign(Gtk.Align.CENTER)
        panel.add_css_class("deck-panel")
        self._is_stage = output == "HDMI-A-1"
        panel.add_css_class("stage" if output == "HDMI-A-1" else "console")
        win.set_child(panel)

        panel.append(self._build_header())
        panel.append(self._build_main_grid())
        panel.append(self._build_strip())
        panel.append(self._build_actions())

        keys = Gtk.EventControllerKey()
        keys.set_propagation_phase(Gtk.PropagationPhase.CAPTURE)
        keys.connect("key-pressed", self._on_key)
        win.add_controller(keys)

        win.present()
        self._refresh_all()
        GLib.timeout_add(1000, self._tick_fast)
        autoclose = os.environ.get("DECK_AUTOCLOSE_MS")
        if autoclose:
            GLib.timeout_add(int(autoclose), self._autoclose)

    def _autoclose(self):
        self.quit()
        return False

    def _focused_output_name(self):
        raw = run(["niri", "msg", "--json", "focused-output"], timeout=3)
        try:
            return json.loads(raw).get("name", "")
        except Exception:
            return ""

    def _on_key(self, _controller, keyval, _keycode, _state):
        if keyval == Gdk.KEY_Escape:
            self.quit()
            return True
        actions = {
            Gdk.KEY_1: self.action_wallpaper,
            Gdk.KEY_2: self.action_night,
            Gdk.KEY_3: self.action_idle,
            Gdk.KEY_4: self.action_mem,
            Gdk.KEY_5: self.action_lock,
            Gdk.KEY_6: self.action_power_menu,
        }
        fn = actions.get(keyval)
        if fn is not None:
            fn()
            return True
        return False

    # ---------------------------------------------------------- layout
    def _zone(self, title):
        box = Gtk.Box(orientation=Gtk.Orientation.VERTICAL, spacing=10)
        box.add_css_class("zone")
        box.set_hexpand(True)
        label = Gtk.Label(label=title)
        label.set_xalign(0)
        label.add_css_class("zone-title")
        box.append(label)
        return box

    def _build_header(self):
        self.clock_label = Gtk.Label()
        self.clock_label.set_xalign(0)
        self.clock_label.add_css_class("clock-big")
        self.date_label = Gtk.Label()
        self.date_label.set_xalign(0)
        self.date_label.add_css_class("date-label")
        left = Gtk.Box(orientation=Gtk.Orientation.VERTICAL, spacing=0)
        left.append(self.clock_label)
        left.append(self.date_label)

        weather_box = Gtk.Box(orientation=Gtk.Orientation.HORIZONTAL, spacing=14)
        weather_box.add_css_class("header-chip")
        weather_box.set_valign(Gtk.Align.CENTER)
        self.weather_icon_label = Gtk.Label(label=I_SUN)
        self.weather_icon_label.add_css_class("weather-icon")
        self.weather_temp_label = Gtk.Label(label="--°")
        self.weather_temp_label.add_css_class("chip-value")
        weather_box.append(self.weather_icon_label)
        weather_box.append(self.weather_temp_label)

        notif_box = Gtk.Box(orientation=Gtk.Orientation.HORIZONTAL, spacing=10)
        notif_box.add_css_class("header-chip")
        notif_box.set_valign(Gtk.Align.CENTER)
        self.notif_chip = notif_box
        self.notif_icon_label = Gtk.Label(label=I_BELL)
        self.notif_icon_label.add_css_class("notif-icon")
        self.notif_count_label = Gtk.Label(label="…")
        self.notif_count_label.add_css_class("chip-value")
        notif_box.append(self.notif_icon_label)
        notif_box.append(self.notif_count_label)

        box = Gtk.Box(orientation=Gtk.Orientation.HORIZONTAL, spacing=12)
        box.append(left)
        spacer = Gtk.Box()
        spacer.set_hexpand(True)
        box.append(spacer)
        box.append(weather_box)
        box.append(notif_box)
        return box

    def _build_main_grid(self):
        grid = Gtk.Grid(column_spacing=12, row_spacing=12)
        grid.set_column_homogeneous(True)
        grid.set_hexpand(True)

        # --- Media ---
        media = self._zone("MEDIA")
        glyph_row = Gtk.Box(orientation=Gtk.Orientation.HORIZONTAL, spacing=12)
        self.media_glyph = Gtk.Image.new_from_icon_name(
            "audio-x-generic-symbolic")
        self.media_glyph.set_pixel_size(
            64 if getattr(self, "_is_stage", False) else 48)
        self.media_glyph.set_valign(Gtk.Align.CENTER)
        self.media_glyph.add_css_class("media-glyph")
        media_text = Gtk.Box(orientation=Gtk.Orientation.VERTICAL, spacing=2)
        self.media_status = Gtk.Label(label="Tidak ada media")
        self.media_status.set_xalign(0)
        self.media_status.add_css_class("muted")
        self.media_title = Gtk.Label(label="—")
        self.media_title.set_xalign(0)
        self.media_title.set_wrap(True)
        self.media_title.set_lines(2)
        self.media_title.set_ellipsize(3)  # PANGO_ELLIPSIZE_END
        self.media_title.add_css_class("media-title")
        self.media_artist = Gtk.Label(label="")
        self.media_artist.set_xalign(0)
        self.media_artist.add_css_class("media-artist")
        media_text.append(self.media_status)
        media_text.append(self.media_title)
        media_text.append(self.media_artist)
        glyph_row.append(self.media_glyph)
        glyph_row.append(media_text)
        media.append(glyph_row)

        self.seek_scale = Gtk.Scale.new_with_range(
            Gtk.Orientation.HORIZONTAL, 0, 1000, 1)
        self.seek_scale.set_draw_value(False)
        self.seek_scale.set_sensitive(False)
        self.seek_scale.connect("change-value", self._on_seek)
        media.append(self.seek_scale)

        time_row = Gtk.Box(orientation=Gtk.Orientation.HORIZONTAL)
        self.pos_label = Gtk.Label(label="--:--")
        self.pos_label.add_css_class("muted")
        self.len_label = Gtk.Label(label="--:--")
        self.len_label.add_css_class("muted")
        spacer = Gtk.Box()
        spacer.set_hexpand(True)
        time_row.append(self.pos_label)
        time_row.append(spacer)
        time_row.append(self.len_label)
        media.append(time_row)

        media_spacer = Gtk.Box()
        media_spacer.set_vexpand(True)
        media.append(media_spacer)

        controls = Gtk.Box(
            orientation=Gtk.Orientation.HORIZONTAL, spacing=8)
        controls.set_halign(Gtk.Align.CENTER)
        self.prev_btn = Gtk.Button(label=I_PREV)
        self.play_btn = Gtk.Button(label=I_PAUSE)
        self.next_btn = Gtk.Button(label=I_NEXT)
        for btn in (self.prev_btn, self.play_btn, self.next_btn):
            btn.add_css_class("media-btn")
        self.prev_btn.connect(
            "clicked", lambda *_: self._playerctl("previous"))
        self.play_btn.connect(
            "clicked", lambda *_: self._playerctl("play-pause"))
        self.next_btn.connect(
            "clicked", lambda *_: self._playerctl("next"))
        controls.append(self.prev_btn)
        controls.append(self.play_btn)
        controls.append(self.next_btn)
        media.append(controls)
        grid.attach(media, 0, 0, 1, 1)

        # --- Vitals ---
        vitals = self._zone("VITALS")
        self.cpu_value = Gtk.Label(label="CPU …")
        self.cpu_value.set_xalign(0)
        self.cpu_value.add_css_class("big-value")
        vitals.append(self.cpu_value)
        self.cpu_bar = Gtk.ProgressBar()
        self.cpu_bar.add_css_class("cpu")
        vitals.append(self.cpu_bar)

        self.ram_value = Gtk.Label(label="RAM …")
        self.ram_value.set_xalign(0)
        self.ram_value.add_css_class("big-value")
        vitals.append(self.ram_value)
        self.ram_bar = Gtk.ProgressBar()
        self.ram_bar.add_css_class("ram")
        vitals.append(self.ram_bar)

        self.spark = Gtk.DrawingArea()
        self.spark.set_size_request(-1, 48)
        self.spark.set_draw_func(self._draw_spark, None, None)
        spark_box = Gtk.Box(orientation=Gtk.Orientation.VERTICAL, spacing=2)
        spark_box.append(self.spark)
        vitals.append(spark_box)

        legend = Gtk.Box(orientation=Gtk.Orientation.HORIZONTAL, spacing=14)
        cpu_leg = Gtk.Label(label="— CPU")
        cpu_leg.add_css_class("legend-cpu")
        ram_leg = Gtk.Label(label="— RAM")
        ram_leg.add_css_class("legend-ram")
        legend.append(cpu_leg)
        legend.append(ram_leg)
        spark_box.append(legend)

        top_title = Gtk.Label(label="PROSES TERBERAT")
        top_title.set_xalign(0)
        top_title.add_css_class("zone-title")
        vitals.append(top_title)
        self.top_labels = []
        for i in range(3):
            lab = Gtk.Label(label="…")
            lab.set_xalign(0)
            lab.add_css_class("top-row")
            if i > 0:
                lab.add_css_class("muted")
            self.top_labels.append(lab)
            vitals.append(lab)
        grid.attach(vitals, 1, 0, 1, 1)

        # --- Link ---
        link = self._zone("LINK")
        self.wifi_label = Gtk.Label(label="WiFi …")
        self.wifi_label.set_xalign(0)
        link.append(self._link_row(I_WIFI, self.wifi_label))
        self.ip_label = Gtk.Label(label="IP …")
        self.ip_label.set_xalign(0)
        link.append(self._link_row(I_GLOBE, self.ip_label))
        self.bt_label = Gtk.Label(label="Bluetooth …")
        self.bt_label.set_xalign(0)
        link.append(self._link_row(I_BT, self.bt_label))
        self.usb_label = Gtk.Label(label="USB …")
        self.usb_label.set_xalign(0)
        link.append(self._link_row(I_USB, self.usb_label))
        self.wallpaper_mode_label = Gtk.Label(label="Wallpaper …")
        self.wallpaper_mode_label.set_xalign(0)
        link.append(self._link_row(I_IMAGE, self.wallpaper_mode_label))
        self.batt_label = Gtk.Label(label="Baterai …")
        self.batt_label.set_xalign(0)
        link.append(self._link_row(I_BATT, self.batt_label))
        self.batt_bar = Gtk.ProgressBar()
        self.batt_bar.add_css_class("battery")
        link.append(self.batt_bar)
        self.batt_time_label = Gtk.Label(label="")
        self.batt_time_label.set_xalign(0)
        self.batt_time_label.add_css_class("muted")
        link.append(self.batt_time_label)

        link_spacer = Gtk.Box()
        link_spacer.set_vexpand(True)
        link.append(link_spacer)

        link_btns = Gtk.Box(orientation=Gtk.Orientation.HORIZONTAL, spacing=8)
        wifi_btn = Gtk.Button(label="WiFi")
        wifi_btn.add_css_class("ghost")
        wifi_btn.connect("clicked", lambda *_: self._close_then(["wifi-menu"]))
        bt_btn = Gtk.Button(label="Bluetooth")
        bt_btn.add_css_class("ghost")
        bt_btn.connect(
            "clicked", lambda *_: self._close_then(["bluetooth-menu"]))
        link_btns.append(wifi_btn)
        link_btns.append(bt_btn)
        mode_btn = Gtk.Button(label="Mode")
        mode_btn.add_css_class("ghost")
        mode_btn.set_tooltip_text("Siklus mode wallpaper (pinned/daily/timebased/random)")
        mode_btn.connect("clicked", lambda *_: self._wallpaper_cycle())
        link_btns.append(mode_btn)
        usb_btn = Gtk.Button(label="Perangkat")
        usb_btn.add_css_class("ghost")
        usb_btn.set_tooltip_text("Buka perangkat USB/MTP di file manager")
        usb_btn.connect("clicked", lambda *_: self._close_then(["device-usb", "open"]))
        link_btns.append(usb_btn)
        usb_to_btn = Gtk.Button(label="Ke HP")
        usb_to_btn.add_css_class("ghost")
        usb_to_btn.set_tooltip_text("Pilih file lokal lalu salin ke folder Download/ di HP")
        usb_to_btn.connect("clicked", lambda *_: self._usb_to_phone())
        link_btns.append(usb_to_btn)
        usb_from_btn = Gtk.Button(label="Dari HP")
        usb_from_btn.add_css_class("ghost")
        usb_from_btn.set_tooltip_text("Buka folder HP untuk mengambil file (masuk ke ~/Downloads/HP-YYYYMMDD/)")
        usb_from_btn.connect("clicked", lambda *_: self._close_then(["device-usb", "open"]))
        link_btns.append(usb_from_btn)
        link.append(link_btns)
        grid.attach(link, 2, 0, 1, 1)

        return grid

    def _link_row(self, icon, value_label):
        row = Gtk.Box(orientation=Gtk.Orientation.HORIZONTAL, spacing=10)
        ic = Gtk.Label(label=icon)
        ic.add_css_class("row-name")
        value_label.add_css_class("row-value")
        row.append(ic)
        row.append(value_label)
        return row

    def _build_strip(self):
        grid = Gtk.Grid(column_spacing=12, row_spacing=12)
        grid.set_column_homogeneous(True)
        grid.set_hexpand(True)

        cal_zone = self._zone("KALENDER")
        self.cal_title = Gtk.Label()
        self.cal_title.set_xalign(0.5)
        self.cal_title.add_css_class("cal-title")
        cal_zone.append(self.cal_title)
        self.cal_grid = Gtk.Grid(column_spacing=4, row_spacing=2)
        self.cal_grid.set_column_homogeneous(True)
        for col, name in enumerate(["Sn", "Sl", "Rb", "Km", "Jm", "Sb", "Mg"]):
            dow = Gtk.Label(label=name)
            dow.set_halign(Gtk.Align.CENTER)
            dow.add_css_class("cal-dow")
            if col >= 5:
                dow.add_css_class("cal-weekend")
            self.cal_grid.attach(dow, col, 0, 1, 1)
        self.cal_cells = []
        for row_i in range(6):
            cells = []
            for col in range(7):
                lab = Gtk.Label(label="")
                lab.set_halign(Gtk.Align.FILL)
                lab.set_xalign(0.5)
                lab.add_css_class("cal-day")
                if col >= 5:
                    lab.add_css_class("cal-weekend")
                self.cal_grid.attach(lab, col, row_i + 1, 1, 1)
                cells.append(lab)
            self.cal_cells.append(cells)
        cal_zone.append(self.cal_grid)
        grid.attach(cal_zone, 0, 0, 1, 1)

        upd_zone = self._zone("UPDATE")
        upd_top = Gtk.Box(orientation=Gtk.Orientation.HORIZONTAL, spacing=10)
        self.updates_icon_label = Gtk.Label(label=I_DOWNLOAD)
        self.updates_icon_label.add_css_class("big-value")
        self.updates_label = Gtk.Label(label="…")
        self.updates_label.set_xalign(0)
        self.updates_label.add_css_class("big-value")
        upd_top.append(self.updates_icon_label)
        upd_top.append(self.updates_label)
        upd_zone.append(upd_top)
        self.updates_summary = Gtk.Label(label="")
        self.updates_summary.set_xalign(0)
        self.updates_summary.add_css_class("muted")
        self.updates_sub = Gtk.Label(label="pacman + AUR")
        self.updates_sub.set_xalign(0)
        self.updates_sub.add_css_class("muted")
        upd_zone.append(self.updates_sub)
        self.updates_list = Gtk.Label(label="")
        self.updates_list.set_xalign(0)
        self.updates_list.set_wrap(True)
        self.updates_list.add_css_class("muted")
        self.updates_list.add_css_class("update-list")
        upd_zone.append(self.updates_list)
        upd_zone.append(self.updates_summary)
        upd_spacer = Gtk.Box()
        upd_spacer.set_vexpand(True)
        upd_zone.append(upd_spacer)
        upd_btn = Gtk.Button(label="Jalankan update")
        upd_btn.add_css_class("ghost")
        upd_btn.set_halign(Gtk.Align.START)
        upd_btn.set_tooltip_text("Buka terminal dan jalankan yay")
        upd_btn.connect("clicked", lambda *_: self._updates_run())
        upd_zone.append(upd_btn)
        grid.attach(upd_zone, 1, 0, 1, 1)

        notif_zone = self._zone("NOTIFIKASI")
        notif_top = Gtk.Box(orientation=Gtk.Orientation.HORIZONTAL, spacing=14)
        self.notif_glyph = Gtk.Label(label=I_BELL)
        self.notif_glyph.add_css_class("notif-glyph")
        notif_count_box = Gtk.Box(orientation=Gtk.Orientation.VERTICAL, spacing=6)
        self.notif_big = Gtk.Label(label="…")
        self.notif_big.set_xalign(0)
        self.notif_big.add_css_class("big-value")
        notif_count_box.append(self.notif_big)
        self.dnd_label = Gtk.Label(label="")
        self.dnd_label.set_halign(Gtk.Align.START)
        self.dnd_label.add_css_class("badge")
        notif_count_box.append(self.dnd_label)
        notif_top.append(self.notif_glyph)
        notif_top.append(notif_count_box)
        notif_zone.append(notif_top)
        self.inhib_label = Gtk.Label(label="")
        self.inhib_label.set_xalign(0)
        self.inhib_label.add_css_class("muted")
        notif_zone.append(self.inhib_label)
        self.notif_hint = Gtk.Label(
            label="Riwayat lengkap ada di Panel swaync.")
        self.notif_hint.set_xalign(0)
        self.notif_hint.add_css_class("muted")
        notif_zone.append(self.notif_hint)
        notif_spacer = Gtk.Box()
        notif_spacer.set_vexpand(True)
        notif_zone.append(notif_spacer)
        notif_btns = Gtk.Box(orientation=Gtk.Orientation.HORIZONTAL, spacing=8)
        panel_btn = Gtk.Button(label="Panel")
        panel_btn.add_css_class("ghost")
        panel_btn.set_tooltip_text("Buka panel notifikasi swaync")
        panel_btn.connect("clicked", lambda *_: self._notif_panel())
        dnd_btn = Gtk.Button(label="Toggle DND")
        dnd_btn.add_css_class("ghost")
        dnd_btn.set_tooltip_text("Aktif/nonaktifkan mode jangan ganggu")
        dnd_btn.connect("clicked", lambda *_: self._notif_dnd())
        clear_btn = Gtk.Button(label="Bersihkan")
        clear_btn.add_css_class("ghost")
        clear_btn.set_tooltip_text("Hapus semua notifikasi")
        clear_btn.connect("clicked", lambda *_: self._notif_clear())
        notif_btns.append(panel_btn)
        notif_btns.append(dnd_btn)
        notif_btns.append(clear_btn)
        notif_zone.append(notif_btns)
        grid.attach(notif_zone, 2, 0, 1, 1)
        return grid

    def _build_actions(self):
        def action_button(glyph, text, tooltip, fn):
            btn = Gtk.Button(label=f"{glyph}  {text}" if glyph else text)
            btn.set_tooltip_text(tooltip)
            btn.add_css_class("action")
            btn.connect("clicked", lambda *_: fn())
            return btn

        self.wallpaper_btn = action_button(
            I_IMAGE, "Wallpaper", "1 — Wallpaper berikutnya",
            self.action_wallpaper)
        self.night_btn = action_button(
            I_MOON, "Night", "2 — Mode malam gammastep",
            self.action_night)
        self.idle_btn = action_button(
            I_COFFEE, "Caffeine", "3 — Jeda/lanjut swayidle",
            self.action_idle)
        self.mem_btn = action_button(
            I_GAUGE, "Hemat", "4 — Toggle mode hemat",
            self.action_mem)
        lock_btn = action_button(
            I_LOCK, "Lock", "5 — Kunci layar", self.action_lock)
        self.power_btn = action_button(
            I_POWER, "Daya", "6 — Menu daya", self.action_power_menu)

        box = Gtk.Box(orientation=Gtk.Orientation.HORIZONTAL, spacing=8)
        box.set_halign(Gtk.Align.CENTER)
        for btn in (
            self.wallpaper_btn, self.night_btn, self.idle_btn,
            self.mem_btn, lock_btn, self.power_btn,
        ):
            box.append(btn)
        return box

    # ---------------------------------------------------------- actions
    def _close_then(self, cmd):
        self.win.close()
        spawn_detached(cmd)
        self.quit()

    def action_wallpaper(self):
        spawn_detached(["wallpaper-rotate"])

    def action_night(self):
        out = run(["nightlight-toggle", "toggle"], timeout=5)
        self._reflect_toggle(self.night_btn, out, '"night-on"')

    def action_idle(self):
        out = run(["idle-toggle", "toggle"], timeout=5)
        self._reflect_toggle(self.idle_btn, out, '"idle-paused"')

    def action_mem(self):
        state_file = HOME / ".local/state/mem-mode"
        try:
            current = state_file.read_text().strip()
        except Exception:
            current = ""
        target = "penuh" if current == "hemat" else "hemat"
        spawn_detached(["mem-mode", target])
        GLib.timeout_add(600, self._refresh_slow_once)

    def action_lock(self):
        self._close_then(["swaylock"])

    def action_power_menu(self):
        self._close_then(["power-menu"])

    def _updates_run(self):
        self._close_then(
            ["alacritty", "--title", "Updates", "-e", "bash", "-c",
             "yay; sleep 5"])

    def _wallpaper_cycle(self):
        spawn_detached(["wallpaper-mode", "cycle"])
        GLib.timeout_add(3000, self._refresh_slow_once)

    def _usb_to_phone(self):
        dialog = Gtk.FileChooserNative.new(
            "Salin ke HP", self.win, Gtk.FileChooserAction.OPEN)
        dialog.set_modal(True)

        def on_response(_dlg, response):
            if response == Gtk.ResponseType.ACCEPT:
                chosen = dialog.get_file()
                if chosen is not None:
                    path = chosen.get_path()
                    if path:
                        self._close_then(["device-usb", "copy-to", path])
                        return
            self.win.present()

        dialog.connect("response", on_response)
        dialog.show()

    def _notif_panel(self):
        self._close_then(["swaync-client", "-t"])

    def _notif_dnd(self):
        run(["swaync-client", "-d"], timeout=3)
        self._refresh_notifications()

    def _notif_clear(self):
        run(["swaync-client", "-C"], timeout=3)
        self._refresh_notifications()

    def _reflect_toggle(self, button, json_out, active_class):
        try:
            cls = json.loads(json_out).get("class", "")
        except Exception:
            cls = ""
        if active_class in cls:
            button.add_css_class("on")
        else:
            button.remove_css_class("on")

    def _playerctl(self, *args):
        cmd = ["playerctl"]
        if self.player_name:
            cmd += ["-p", self.player_name]
        cmd += list(args)
        run(cmd, timeout=3)
        self._tick_fast()

    def _on_seek(self, _scale, _scroll, value):
        if not self.length_us:
            return True
        target_us = int(value / 1000 * self.length_us)
        delta_sec = int((target_us - self.position_us) / 1_000_000)
        if delta_sec:
            cmd = ["playerctl"]
            if self.player_name:
                cmd += ["-p", self.player_name]
            cmd += ["seek", str(delta_sec)]
            run(cmd, timeout=3)
        return True

    # ---------------------------------------------------------- drawing
    def _draw_spark(self, *args):
        # GTK4 memanggil draw-func dengan (area, cr, width, height, data, ...)
        cr, width, height = args[1], args[2], args[3]
        def stroke(buf, color):
            if len(buf) < 2:
                return
            denom = max(1, min(59, len(buf) - 1))
            for i, val in enumerate(buf):
                x = i * (width - 4) / denom + 2
                y = height - 3 - (val / 100) * (height - 6)
                cr.line_to(x, y) if i else cr.move_to(x, y)
            last_x = (len(buf) - 1) * (width - 4) / denom + 2
            cr.line_to(last_x, height - 3)
            cr.line_to(2, height - 3)
            cr.close_path()
            cr.set_source_rgba(color[0], color[1], color[2], 0.18)
            cr.fill_preserve()
            cr.set_source_rgb(*color)
            cr.set_line_width(2)
            cr.stroke()

        stroke(self.cpu_buf, self.palette["primary"])
        stroke(self.ram_buf, self.palette["tertiary"])

    # ---------------------------------------------------------- data
    def _refresh_all(self):
        self._tick_fast()
        self._refresh_slow_once()
        self._refresh_calendar()
        night = run(["nightlight-toggle"], timeout=3)
        self._reflect_toggle(self.night_btn, night, '"night-on"')
        idle = run(["idle-toggle"], timeout=3)
        self._reflect_toggle(self.idle_btn, idle, '"idle-paused"')
        self._refresh_mem_label()

    def _refresh_slow_once(self):
        self._refresh_weather()
        self._refresh_updates()
        self._refresh_notifications()
        self._refresh_link()
        self._refresh_top()
        self._refresh_mem_label()
        return False

    def _tick_fast(self):
        self.tick_count += 1
        self._refresh_clock()
        self._refresh_media()
        self._refresh_vitals()
        if self.tick_count % 15 == 0:
            self._refresh_notifications()
            self._refresh_link()
        return True

    def _refresh_clock(self):
        now = datetime.datetime.now()
        self.clock_label.set_text(now.strftime("%H:%M"))
        self.date_label.set_text(
            f"{WEEKDAY_ID[now.weekday()]}, {now.day} "
            f"{MONTH_ID[now.month - 1]} {now.year}")

    def _refresh_media(self):
        raw = run(
            ["playerctl", "metadata",
             "--format",
             "{{status}}|{{artist}}|{{title}}|{{position}}|{{length}}|{{playerName}}"],
            timeout=2,
        )
        if not raw or "|" not in raw:
            self.player_name = ""
            self.length_us = 0
            self.media_status.set_text("Tidak ada media")
            self.media_title.set_text("—")
            self.media_artist.set_text("")
            self.play_btn.set_label(I_PLAY)
            for btn in (self.prev_btn, self.play_btn, self.next_btn):
                btn.set_sensitive(False)
            self.seek_scale.set_sensitive(False)
            self.seek_scale.set_visible(False)
            self.len_label.set_visible(False)
            return

        parts = raw.split("|")
        while len(parts) < 6:
            parts.append("")
        status, artist, title, position, length, player = parts[:6]
        self.player_name = player
        self.position_us = int(position or 0)
        self.length_us = int(length or 0)

        self.media_status.set_text(
            f"{status.upper()} · {player or 'player'}")
        self.media_title.set_text(title or "—")
        self.media_artist.set_text(artist)
        self.play_btn.set_label(
            I_PAUSE if status == "Playing" else I_PLAY)
        for btn in (self.prev_btn, self.play_btn, self.next_btn):
            btn.set_sensitive(True)
        if self.length_us > 0:
            self.seek_scale.set_visible(True)
            self.len_label.set_visible(True)
            self.seek_scale.set_sensitive(True)
            self.seek_scale.set_value(
                self.position_us * 1000 / self.length_us)
        else:
            self.seek_scale.set_sensitive(False)
            self.seek_scale.set_visible(False)
            self.len_label.set_visible(False)
        self.pos_label.set_text(fmt_time(self.position_us))
        self.len_label.set_text(fmt_time(self.length_us))

    def _refresh_vitals(self):
        total, idle = read_cpu_stat()
        if self.prev_cpu is not None and total > self.prev_cpu[0]:
            d_total = total - self.prev_cpu[0]
            d_idle = idle - self.prev_cpu[1]
            cpu_pct = round((d_total - d_idle) * 100 / d_total)
        else:
            cpu_pct = None
        self.prev_cpu = (total, idle)

        ram_pct, used_gib = read_mem()
        if cpu_pct is not None:
            self.cpu_buf.append(cpu_pct)
            self.cpu_buf = self.cpu_buf[-60:]
            self.cpu_value.set_text(f"CPU {cpu_pct}%")
            self.cpu_bar.set_fraction(cpu_pct / 100)
        self.ram_buf.append(ram_pct)
        self.ram_buf = self.ram_buf[-60:]
        self.ram_value.set_text(f"RAM {ram_pct}% · {used_gib:.1f} GiB")
        self.ram_bar.set_fraction(ram_pct / 100)
        self.spark.queue_draw()

    def _refresh_weather(self):
        raw = run(["waybar-weather"], timeout=5)
        text = "--°"
        tooltip = ""
        try:
            data = json.loads(raw)
            text = data.get("text", text) or text
            tooltip = data.get("tooltip", "")
        except Exception:
            pass
        parts = text.split(" ", 1)
        if len(parts) == 2 and len(parts[0]) <= 2:
            icon, temp = parts
        else:
            icon, temp = I_SUN, text
        self.weather_icon_label.set_text(icon)
        self.weather_temp_label.set_text(temp)
        if tooltip:
            self.weather_icon_label.set_tooltip_text(tooltip)
            self.weather_temp_label.set_tooltip_text(tooltip)

    def _refresh_updates(self):
        cache = HOME / ".cache/waybar/updates.json"
        text = ""
        tooltip = ""
        try:
            data = json.loads(cache.read_text())
            text = data.get("text", "")
            tooltip = data.get("tooltip", "")
        except Exception:
            raw = run(["waybar-updates"], timeout=15)
            try:
                data = json.loads(raw)
                text = data.get("text", "")
                tooltip = data.get("tooltip", "")
            except Exception:
                text = ""
        if text:
            split_text = text.split(" ", 1)
            if len(split_text) == 2:
                icon, count = split_text
            else:
                icon, count = I_DOWNLOAD, text
            self.updates_icon_label.set_text(icon)
            self.updates_label.set_text(count)
            self.updates_icon_label.remove_css_class("muted")
            self.updates_label.remove_css_class("muted")
            rows = []
            for line in tooltip.splitlines():
                parts = line.split()
                if len(parts) >= 3:
                    rows.append(f"• {parts[0]} → {parts[-1]}")
            self.updates_list.set_text("\n".join(rows[:5]))
            self.updates_summary.set_text(
                f"Menampilkan {min(len(rows), 5)} dari {count}"
                if count.isdigit() else "")
        else:
            self.updates_icon_label.set_text(I_CHECK)
            self.updates_label.set_text("Mutakhir")
            self.updates_icon_label.add_css_class("muted")
            self.updates_label.add_css_class("muted")
            self.updates_list.set_text("")
            self.updates_summary.set_text("")

    def _refresh_notifications(self):
        count = run(["swaync-client", "-c"], timeout=3) or "0"
        dnd = run(["swaync-client", "-D"], timeout=3) == "true"
        icon = I_BELL_OFF if dnd else I_BELL
        self.notif_icon_label.set_text(icon)
        self.notif_count_label.set_text(count)
        self.notif_glyph.set_text(icon)
        self.notif_big.set_text(f"{count} notifikasi")
        self.dnd_label.set_text("DND aktif" if dnd else "DND nonaktif")
        inhib = run(["swaync-client", "-In"], timeout=3) or "0"
        self.inhib_label.set_text(f"Inhibitor aktif: {inhib}")
        for widget in (self.notif_chip, self.notif_glyph, self.dnd_label):
            if dnd:
                widget.add_css_class("warn")
            else:
                widget.remove_css_class("warn")

    def _refresh_link(self):
        # WiFi: baris aktif nmcli diawali "*:"
        wifi = "Tidak terhubung"
        for line in run(
                ["nmcli", "-t", "-f", "IN-USE,SSID,SIGNAL", "dev", "wifi"],
                timeout=4).splitlines():
            if line.startswith("*:"):
                rest = line[2:]
                ssid, _, signal = rest.rpartition(":")
                wifi = f"{ssid or 'Tersembunyi'} · {signal}%"
                break
        self.wifi_label.set_text(wifi)
        ip_out = run(["nmcli", "-t", "-f", "IP4.ADDRESS", "device", "show"],
                     timeout=4)
        ip_value = ""
        for line in ip_out.splitlines():
            if line.startswith("IP4.ADDRESS"):
                ip_value = line.rsplit(":", 1)[1].strip().split("/")[0]
                if ip_value:
                    break
        self.ip_label.set_text(ip_value or "—")
        usb_info = run(["device-usb", "status"], timeout=4)
        mtp_line = next((l.strip() for l in usb_info.splitlines()
                         if "MTP:" in l), "")
        storage_line = next((l.strip() for l in usb_info.splitlines()
                             if "Penyimpanan USB:" in l), "")
        mounted_line = next((l.strip() for l in usb_info.splitlines()
                             if "Terpasang di:" in l), "")
        device_line = next((l.strip() for l in usb_info.splitlines()
                            if "OPPO" in l or "realme" in l), "")
        dev_name = ""
        if device_line and "realme" in device_line:
            dev_name = "realme " + device_line.rsplit("realme ", 1)[1].strip()
        if mounted_line:
            where = mounted_line.replace("Terpasang di: ", "")
            if "mtp:" in where:
                self.usb_label.set_text(
                    (dev_name + " · tersambung") if dev_name else "MTP · tersambung")
            else:
                self.usb_label.set_text(where + " (terpasang)")
        elif mtp_line:
            clean = mtp_line.replace("MTP: ", "")
            self.usb_label.set_text(
                f"{dev_name} · {clean}" if dev_name else f"MTP · {clean}")
        elif storage_line:
            self.usb_label.set_text(storage_line.replace("Penyimpanan USB: ", ""))
        else:
            self.usb_label.set_text("Tidak terdeteksi")

        # Bluetooth: perangkat terhubung + baterai; bila terputus,
        # tampilkan baterai terakhir yang tercatat (cache per MAC).
        cache_file = HOME / ".cache/deck-bt-battery.json"
        cache = {}
        try:
            cache = json.loads(cache_file.read_text())
        except Exception:
            cache = {}
        bt = "Tidak terhubung"
        if "Powered: yes" in run(["bluetoothctl", "show"], timeout=4):
            devices = run(["bluetoothctl", "devices", "Connected"],
                          timeout=4)
            first = devices.splitlines()[0] if devices else ""
            fields = first.split(" ", 2)
            if len(fields) == 3 and fields[0] == "Device":
                mac, name = fields[1], fields[2]
                info = run(["bluetoothctl", "info", mac], timeout=4)
                m = re.search(r"Battery Percentage: 0x[0-9a-fA-F]+ \(\d+\)",
                              info)
                if m:
                    cache[mac] = {"name": name, "pct": int(m.group(1))}
                    try:
                        cache_file.parent.mkdir(parents=True, exist_ok=True)
                        cache_file.write_text(json.dumps(cache))
                    except Exception:
                        pass
                    bt = f"{name} \u00b7 {m.group(1)}%"
                else:
                    bt = name
            elif cache:
                last = max(cache.values(), key=lambda v: v.get("pct", 0))
                bt = f"{last.get('name', 'Perangkat')} \u00b7 {last.get('pct', '?')}% (terakhir)"
            else:
                bt = "Menyala, tidak ada perangkat"
        else:
            bt = "Bluetooth mati"
        self.bt_label.set_text(bt)

        # Baterai laptop dari /sys
        batt_text = "—"
        frac = 0.0
        for cap_file in sorted(
                pathlib.Path("/sys/class/power_supply").glob("BAT*/capacity")):
            try:
                cap = int(cap_file.read_text().strip())
                status = (cap_file.parent / "status").read_text().strip()
                status_id = {
                    "Charging": "Mengisi",
                    "Discharging": "Baterai",
                    "Not charging": "Penuh (AC)",
                    "Full": "Penuh",
                }.get(status, status)
                batt_text = f"{cap}% · {status_id}"
                frac = cap / 100
                break
            except Exception:
                continue
        self.batt_label.set_text(batt_text)
        self.batt_bar.set_fraction(frac)
        self.batt_time_label.set_text(self._battery_time() or "Sisa waktu: —")
        mode = run(["wallpaper-mode", "status"], timeout=3) or "daily"
        mode_names = {"pinned": "Permanen", "daily": "Harian 07:00",
                      "timebased": "Per waktu", "random": "Acak tiap jam"}
        self.wallpaper_mode_label.set_text(
            f"Wallpaper: {mode_names.get(mode, mode)}")
        current = run(["wallpaper-rotate", "--current"], timeout=3)
        if current:
            self.wallpaper_mode_label.set_tooltip_text(
                pathlib.Path(current).name)

    def _battery_time(self):
        devices = run(["upower", "-e"], timeout=3)
        path = next((l.strip() for l in devices.splitlines()
                     if "battery_" in l), "")
        if not path:
            return ""
        info = run(["upower", "-i", path], timeout=3)
        for line in info.splitlines():
            stripped = line.strip()
            if stripped.startswith(("time to empty:", "time to full:")):
                value = stripped.split(":", 1)[1].strip()
                return f"Sisa waktu {value}"
        return ""

    def _refresh_top(self):
        out = run(["ps", "-eo", "pid=,rss=,comm=", "--sort=-rss"], timeout=3)
        totals = {}
        for line in out.splitlines():
            parts = line.split()
            if len(parts) >= 3 and int(parts[0]) != os.getpid():
                totals[parts[2]] = totals.get(parts[2], 0) + int(parts[1])
        rows = sorted(totals.items(), key=lambda kv: kv[1], reverse=True)[:3]
        for i, lab in enumerate(self.top_labels):
            if i < len(rows):
                lab.set_text(f"{rows[i][0]} · {rows[i][1] / 1024:.0f} MB")
            else:
                lab.set_text("—")

    def _refresh_mem_label(self):
        state_file = HOME / ".local/state/mem-mode"
        try:
            current = state_file.read_text().strip()
        except Exception:
            current = ""
        self.mem_btn.set_label(
            f"{I_GAUGE}  Hemat{' ON' if current == 'hemat' else ''}")
        if current == "hemat":
            self.mem_btn.add_css_class("on")
        else:
            self.mem_btn.remove_css_class("on")

    def _refresh_calendar(self):
        now = datetime.date.today()
        weeks = calendar_mod.monthcalendar(now.year, now.month)
        self.cal_title.set_text(
            f"{MONTH_ID[now.month - 1]} {now.year}")
        for row_i in range(6):
            week = weeks[row_i] if row_i < len(weeks) else [0] * 7
            for col, day in enumerate(week):
                lab = self.cal_cells[row_i][col]
                lab.set_text(str(day) if day else "")
                lab.set_visible(row_i < len(weeks))
                lab.remove_css_class("cal-today")
                if day == now.day:
                    lab.add_css_class("cal-today")


def main():
    lock_path = HOME / ".cache/deck.lock"
    lock_path.parent.mkdir(parents=True, exist_ok=True)
    lock_fd = open(lock_path, "w")
    try:
        fcntl.flock(lock_fd, fcntl.LOCK_EX | fcntl.LOCK_NB)
    except OSError:
        print("DECK sudah terbuka", file=sys.stderr)
        return 0
    app = Deck()
    return app.run([])
    # lock_fd sengaja tidak ditutup: kunci hidup selama proses.


if __name__ == "__main__":
    sys.exit(main())
