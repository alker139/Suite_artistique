#!/bin/bash
set -u
[ "$(id -u)" -eq 0 ] && { echo "Lancez sans sudo."; exit 1; }
D="$(xdg-user-dir DESKTOP 2>/dev/null || true)"
if [ -z "$D" ] || [ "$D" = "$HOME" ]; then D="$HOME/Desktop"; fi
mkdir -p "$D/Images/Gimp" "$D/Presets" "$HOME/Sauvegarde_Images"
touch "$HOME/.gtk-bookmarks"
grep -qsF "$D/Images/Gimp" "$HOME/.gtk-bookmarks" || echo "file://$D/Images/Gimp Gimp" >> "$HOME/.gtk-bookmarks"
for a in gimp mtpaint inkscape pinta scribus ristretto gpick gcolor3 display-im6; do
  f="$(find /usr/share/applications -maxdepth 1 -type f -iname "*$a*.desktop" -print -quit 2>/dev/null)"
  if [ -n "$f" ]; then cp -f "$f" "$D/"; chmod +x "$D/$(basename "$f")"; fi
done
mkdir -p "$HOME/.config/libfm"
[ -f "$HOME/.config/libfm/libfm.conf" ] || printf '[config]\nquick_exec=1\n' > "$HOME/.config/libfm/libfm.conf"
