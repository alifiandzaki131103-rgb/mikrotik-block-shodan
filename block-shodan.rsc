# ============================================================================
# MikroTik RouterOS - Block Shodan Scanners
# ============================================================================
# Generated: 2026-05-13 | Total entries: 14 CIDR blocks
# USAGE: /import file-name=block-shodan.rsc
# ============================================================================
# Shodan.io adalah search engine yang scan semua IP publik di internet.
# Script ini memblok known Shodan scanner IP ranges agar device/network
# tidak terindeks di Shodan.
# ============================================================================

# --- Clear existing list ---
/ip firewall address-list remove [find where list=SHODAN dynamic=no]

# ---- Primary Shodan Infrastructure (AS216295) ----
/ip firewall address-list add list=SHODAN address=71.6.128.0/17 comment="Shodan - Primary scanning block"
/ip firewall address-list add list=SHODAN address=66.240.192.0/18 comment="Shodan - Legacy infrastructure"
/ip firewall address-list add list=SHODAN address=66.240.236.0/22 comment="Shodan - Census scanners"

# ---- Shodan Census Scanners (198.20.x.x) ----
/ip firewall address-list add list=SHODAN address=198.20.69.0/24 comment="Shodan - Census scanner"
/ip firewall address-list add list=SHODAN address=198.20.70.0/24 comment="Shodan - Census scanner"
/ip firewall address-list add list=SHODAN address=198.20.87.0/24 comment="Shodan - Census scanner"
/ip firewall address-list add list=SHODAN address=198.20.99.0/24 comment="Shodan - Census scanner"

# ---- Netherlands-based Scanners ----
/ip firewall address-list add list=SHODAN address=80.82.77.0/24 comment="Shodan - NL scanner node"
/ip firewall address-list add list=SHODAN address=80.82.78.0/24 comment="Shodan - NL scanner node"

# ---- Additional Scanning Nodes ----
/ip firewall address-list add list=SHODAN address=93.120.27.0/24 comment="Shodan - Census scanner"
/ip firewall address-list add list=SHODAN address=94.102.49.0/24 comment="Shodan - Scanner node"
/ip firewall address-list add list=SHODAN address=185.163.109.0/24 comment="Shodan - Scanner node"
/ip firewall address-list add list=SHODAN address=209.126.110.0/24 comment="Shodan - Scanner node"
/ip firewall address-list add list=SHODAN address=64.62.202.0/24 comment="Shodan - Vultr scanner node"

# ============================================================================
# FIREWALL RULES - Drop all traffic from Shodan
# ============================================================================

# Drop incoming dari Shodan (input chain - protect router itself)
/ip firewall filter add chain=input src-address-list=SHODAN action=drop \
    comment="DROP Shodan scanners - input" place-before=0

# Drop forward dari Shodan (forward chain - protect LAN/customers)
/ip firewall filter add chain=forward src-address-list=SHODAN action=drop \
    comment="DROP Shodan scanners - forward" place-before=0

# ============================================================================
# OPTIONAL: Log sebelum drop (uncomment untuk monitoring)
# ============================================================================
# /ip firewall filter add chain=input src-address-list=SHODAN action=log \
#     log-prefix="SHODAN-BLOCKED" comment="LOG Shodan scanners" place-before=0
