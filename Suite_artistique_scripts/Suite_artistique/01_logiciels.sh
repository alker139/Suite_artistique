#!/bin/bash
set -u
[ "$(id -u)" -eq 0 ] && { echo "Lancez sans sudo."; exit 1; }
sudo apt-get update
for p in gimp ristretto mtpaint inkscape scribus pinta gpick gcolor3 imagemagick rsync htop zram-tools fonts-lato fonts-open-sans fonts-roboto; do
  sudo apt-get install -y "$p" || echo "!! non installé : $p"
done
