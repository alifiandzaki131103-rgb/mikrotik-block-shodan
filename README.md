# MikroTik Block Shodan Scanners

Script firewall MikroTik RouterOS untuk memblok Shodan.io scanner agar perangkat dan jaringan tidak terindeks di Shodan.

## Apa itu Shodan?

[Shodan](https://www.shodan.io) adalah search engine yang melakukan scanning terhadap semua IP publik di internet. Shodan mengindeks port terbuka, banner service, dan informasi perangkat. Ini bisa menjadi risiko keamanan karena attacker menggunakan Shodan untuk menemukan target.

## Fitur

- ✅ Block 14 CIDR range Shodan scanner yang diketahui
- ✅ Proteksi router (input chain) dan LAN/pelanggan (forward chain)
- ✅ Safe re-import (auto-clear list sebelum add)
- ✅ Optional logging untuk monitoring

## IP Ranges yang Diblok

| CIDR | Keterangan |
|------|------------|
| 71.6.128.0/17 | Primary Shodan scanning block |
| 66.240.192.0/18 | Legacy infrastructure |
| 66.240.236.0/22 | Census scanners |
| 198.20.69.0/24 | Census scanner |
| 198.20.70.0/24 | Census scanner |
| 198.20.87.0/24 | Census scanner |
| 198.20.99.0/24 | Census scanner |
| 80.82.77.0/24 | NL scanner node |
| 80.82.78.0/24 | NL scanner node |
| 93.120.27.0/24 | Census scanner |
| 94.102.49.0/24 | Scanner node |
| 185.163.109.0/24 | Scanner node |
| 209.126.110.0/24 | Scanner node |
| 64.62.202.0/24 | Vultr scanner node |

## Cara Pakai

### 1. Upload file ke router

```bash
scp block-shodan.rsc admin@ROUTER_IP:/
```

### 2. Import via terminal RouterOS

```routeros
/import file-name=block-shodan.rsc
```

### 3. Verifikasi

```routeros
/ip firewall address-list print where list=SHODAN
/ip firewall filter print where comment~"Shodan"
```

## Enable Logging (Optional)

Uncomment baris log di file `.rsc` atau tambahkan manual:

```routeros
/ip firewall filter add chain=input src-address-list=SHODAN action=log \
    log-prefix="SHODAN-BLOCKED" comment="LOG Shodan scanners" place-before=0
```

## Catatan

- `place-before=0` memastikan rule berada di paling atas chain
- Range `71.6.128.0/17` mencakup mayoritas scanner Shodan
- Script aman untuk di-import ulang (ada clear list di awal)
- Update berkala disarankan karena Shodan bisa menambah IP baru

## Lisensi

MIT
