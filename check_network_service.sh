#!/bin/bash

echo "Checking for common network configuration services..."

# Check for Netplan
if command -v netplan &> /dev/null || [ -d "/etc/netplan" ]; then
    echo "Netplan is likely used for network configuration."
    exit 0
fi

# Check for NetworkManager
if command -v nmcli &> /dev/null; then
    if systemctl is-active --quiet NetworkManager; then
        echo "NetworkManager is used for network configuration."
        exit 0
    fi
fi

# Check for systemd-networkd
if command -v networkctl &> /dev/null; then
    if systemctl is-active --quiet systemd-networkd; then
        echo "systemd-networkd is used for network configuration."
        exit 0
    fi
fi

# Check for ifupdown (Debian/Ubuntu legacy)
if [ -f "/etc/network/interfaces" ]; then
    echo "ifupdown (via /etc/network/interfaces) is likely used for network configuration."
    exit 0
fi

echo "No common network configuration service (Netplan, NetworkManager, systemd-networkd, ifupdown) detected or active."
exit 1
