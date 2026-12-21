# project-mikrotik
Blokir IP Otomatis Pakai Jadwal 

Nama Heru Firasnyah
Kelas XJKT

Di projek ini saya akan coba blokir IP 8.8.8.8 di mikrotik, terus blokirnya saya bikin nyala dan mati sendiri sesuai jam.
Alat yang saya pakai router,winbox sama kabel LAN
pertama saya basic configurasi dulu
setelah internet nya jalan, saya buat rule di firewall buat drop ke 8.8.8.8. Terus saya atur jam router dan buat 2 jadwal di Scheduler, blokir nyala jam 07.00 dan mati jam 15.00
Saya tes ping di cmd, waktu diblokir hasilnya request timed out waktu dimatikan muncul reply lagi
File konfigurasinya ada di projek.rsc.
