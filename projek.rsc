# 2026-12-21 13:37:01 by RouterOS 7.22.1
# software id = IQ1U-E550
#
# model = RB941-2nD
# serial number = 8B3408333E67
/interface wireless
set [ find default-name=wlan1 ] ssid=MikroTik
/interface wireless security-profiles
set [ find default=yes ] supplicant-identity=MikroTik
/ip address
add address=192.168.88.1/24 comment="default configuration" interface=ether1 \
    network=192.168.88.0
add address=192.168.10.1/28 interface=ether2 network=192.168.10.0
/ip dhcp-client
add interface=ether1 name=client1
/ip dns
set allow-remote-requests=yes
/ip firewall filter
add action=drop chain=forward comment=blokir-ip disabled=yes dst-address=\
    8.8.8.8
/ip firewall nat
add action=masquerade chain=srcnat out-interface=ether1
/system clock
set time-zone-name=Asia/Jakarta
/system ntp client
set enabled=yes
/system ntp client servers
add address=pool.ntp.org
/system scheduler
add disabled=yes interval=7h name=blokir-on on-event=\
    "/ip firewall filter enable [find comment=\"blokir-ip\"" policy=\
    ftp,reboot,read,write,policy,test,password,sniff,sensitive,romon \
    start-date=2026-12-21 start-time=13:28:23
add disabled=yes interval=15h name=blokir-off on-event=\
    "/ip firewall filter disable [find comment=\"blokir-ip\"" policy=\
    ftp,reboot,read,write,policy,test,password,sniff,sensitive,romon \
    start-date=2026-12-21 start-time=13:30:36
