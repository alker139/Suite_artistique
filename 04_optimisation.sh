#!/bin/bash
set -u
[ "$(id -u)" -eq 0 ] && { echo "Lancez sans sudo."; exit 1; }
sudo systemctl disable --now ModemManager triggerhappy avahi-daemon 2>/dev/null || true
echo 'vm.swappiness=10' | sudo tee /etc/sysctl.d/99-swappiness.conf >/dev/null
sudo systemctl disable --now dphys-swapfile 2>/dev/null || true
sudo systemctl restart systemd-sysctl zramswap 2>/dev/null || true
echo "Réglages appliqués si les services existent."
