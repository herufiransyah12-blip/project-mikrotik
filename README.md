# project-mikrotik

Blokir IP 8.8.8.8 di MikroTik secara otomatis pakai jadwal.

Nama: Heru Firansyah
Kelas: XJKT

## Alat yang dipakai

- Router MikroTik RB941-2nD (RouterOS 7.22.1)
- WinBox
- Kabel LAN
- CMD buat tes ping

## Langkah

1. Basic configuration dulu, atur IP address sampai internetnya jalan.
2. Buat rule di Firewall > Filter Rules: chain `forward`, action `drop`, dst. address `8.8.8.8`, comment `blokir-ip`. Awalnya dibikin disabled.
3. Atur jam router (timezone Asia/Jakarta, NTP aktif).
4. Buat 2 jadwal di Scheduler:
   - `blokir-on` jam 07:00 -> `/ip firewall filter enable [find comment="blokir-ip"]`
   - `blokir-off` jam 15:00 -> `/ip firewall filter disable [find comment="blokir-ip"]`
5. Tes ping 8.8.8.8 di CMD. Waktu diblokir hasilnya request timed out, waktu dimatikan muncul reply lagi.

## Isi repo

- `projek.rsc` - file konfigurasi router, bisa di-import lewat WinBox atau terminal pakai `/import file-name=projek.rsc`
- `docs/` - screenshot hasil praktik

## Screenshot

Firewall rule:

![Firewall rule](docs/01-firewall-rule.png)

Scheduler:

![Scheduler](docs/02-scheduler.png)

Ping waktu diblokir:

![Ping diblokir](docs/03-ping-diblokir.png)

Ping setelah blokir dimatikan:

![Ping normal](docs/04-ping-setelah-dibuka.png)
