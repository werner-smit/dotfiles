#!/bin/bash

TUN="tun0"
ICON_CONNECTED="VPN 🟢"
ICON_DISCONNECTED="🔴"

# Check if tun0 exists and is up
if ip link show "$TUN" 2>/dev/null | grep -q "state UNKNOWN"; then
    echo "$ICON_CONNECTED"
else
    echo "$ICON_DISCONNECTED"
fi
