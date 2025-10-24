#!/bin/bash
VPN_INTERFACE="tun0" # Veya WireGuard için kullandığınız interface adı (wg0 vb.)

if ip a show $VPN_INTERFACE | grep -q "inet "; then
    # VPN Bağlı:
    echo '{"text": "AÇIK", "class": "vpn-active"}'
else
    # VPN Bağlı Değil:
    echo '{"text": "KAPALI", "class": "vpn-inactive"}'
fi
