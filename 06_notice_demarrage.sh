#!/bin/bash
set -u
[ "$(id -u)" -eq 0 ] && { echo "Lancez sans sudo."; exit 1; }
D="$(xdg-user-dir DESKTOP 2>/dev/null || true)"
if [ -z "$D" ] || [ "$D" = "$HOME" ]; then D="$HOME/Desktop"; fi
mkdir -p "$D" "$HOME/.config/labwc"
if [ ! -f "$D/Raccourcis.txt" ]; then
cat > "$D/Raccourcis.txt" <<'EOF'
RACCOURCIS (touche Windows + lettre)
G GIMP | M mtPaint | I Inkscape | P Pinta | S Scribus
R Ristretto | K Gpick | C Color Picker | X ImageMagick | T Terminal
Enregistrer : Fichier > Enregistrer sous (.xcf) ou Exporter sous (PNG, JPG).
Dossier de travail : Bureau > Images > Gimp. Sauvegarde toutes les heures.
EOF
fi
A="$HOME/.config/labwc/autostart"
if [ ! -f "$A" ]; then
  if [ -f /etc/xdg/labwc/autostart ]; then cp /etc/xdg/labwc/autostart "$A"; else touch "$A"; fi
fi
grep -qF 'Raccourcis.txt' "$A" || echo "sleep 5 && xdg-open \"$D/Raccourcis.txt\" &" >> "$A"
