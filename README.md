# Project Mikrotik — Blokir IP Otomatis Sesuai Jadwal

Praktik konfigurasi MikroTik RouterOS untuk memblokir akses ke IP `8.8.8.8` secara otomatis: blokir **aktif** pukul 07:00 dan **nonaktif** pukul 15:00, diatur lewat fitur Scheduler.

| | |
|---|---|
| **Nama** | Heru Firansyah |
| **Kelas** | XJKT |
| **Perangkat** | MikroTik RB941-2nD (RouterOS 7.22.1) |
| **Aplikasi** | WinBox |

## Tujuan

Memblokir ping/akses ke IP `8.8.8.8` pada jam tertentu (07:00–15:00) tanpa perlu mengaktifkan atau mematikan rule secara manual.

## Alat

- Router MikroTik
- WinBox
- Kabel LAN
- PC untuk pengujian (`ping` di Command Prompt)

## Langkah-Langkah

1. **Basic configuration** — atur IP address dan pastikan koneksi internet berjalan.
2. **Buat filter rule** — di menu *IP → Firewall → Filter Rules*, tambahkan rule:
   - Chain: `forward`
   - Action: `drop`
   - Dst. Address: `8.8.8.8`
   - Comment: `blokir-ip`
   - Status awal: *disabled*
3. **Atur jam router** — pastikan zona waktu `Asia/Jakarta` dan NTP client aktif agar jadwal tidak meleset.
4. **Buat 2 jadwal di Scheduler** — menu *System → Scheduler*:
   - `blokir-on` — mulai 07:00, interval 1 hari, perintah: `/ip firewall filter enable [find comment="blokir-ip"]`
   - `blokir-off` — mulai 15:00, interval 1 hari, perintah: `/ip firewall filter disable [find comment="blokir-ip"]`
5. **Uji coba** — jalankan `ping 8.8.8.8` di Command Prompt saat rule aktif (hasil: *Request timed out*) dan saat rule nonaktif (hasil: *Reply*).

## Struktur Repo

```
.
├── README.md
├── projek.rsc                  # file konfigurasi RouterOS (bisa di-import via WinBox/FTP)
└── docs/
    ├── 01-firewall-rule.png    # rule firewall "blokir-ip"
    ├── 02-scheduler.png        # jadwal blokir-on dan blokir-off
    ├── 03-ping-diblokir.png    # hasil ping saat IP diblokir
    └── 04-ping-setelah-dibuka.png # hasil ping setelah blokir dimatikan
```

## Cara Pakai File Konfigurasi

1. Buka WinBox dan login ke router.
2. Masuk ke menu *Files*, drag & drop `projek.rsc` ke router.
3. Buka *New Terminal*, lalu jalankan:

   ```routeros
   /import file-name=projek.rsc
   ```

> **Catatan:** `projek.rsc` berisi konfigurasi lengkap dalam kondisi saat praktik (termasuk IP address dan pengaturan interface), jadi sesuaikan dulu dengan topologi jaringanmu sebelum di-import.

## Bukti / Dokumentasi

| Firewall Filter Rule | Scheduler |
|---|---|
| ![Rule blokir-ip](docs/01-firewall-rule.png) | ![Scheduler](docs/02-scheduler.png) |

| Saat Diblokir | Setelah Blokir Dibuka |
|---|---|
| ![Ping gagal](docs/03-ping-diblokir.png) | ![Ping berhasil](docs/04-ping-setelah-dibuka.png) |
