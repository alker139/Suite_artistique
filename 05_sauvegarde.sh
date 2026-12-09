#!/bin/bash
set -u
[ "$(id -u)" -eq 0 ] && { echo "Lancez sans sudo."; exit 1; }
USB_NAME="" # Renseigner le nom de la clé USB si souhaité.
D="$(xdg-user-dir DESKTOP 2>/dev/null || true)"
if [ -z "$D" ] || [ "$D" = "$HOME" ]; then D="$HOME/Desktop"; fi
mkdir -p "$D/Images" "$HOME/Sauvegarde_Images"
TMP="$(mktemp)"
(crontab -l 2>/dev/null | grep -vF "# graphisme"
 echo "0 * * * * rsync -a \"$D/Images/\" \"$HOME/Sauvegarde_Images/\" # graphisme"
 if [ -n "$USB_NAME" ]; then
   echo "0 * * * * mountpoint -q \"/media/$USER/$USB_NAME\" && mkdir -p \"/media/$USER/$USB_NAME/Images\" && rsync -rt \"$D/Images/\" \"/media/$USER/$USB_NAME/Images/\" # graphisme"
 fi) > "$TMP"
crontab "$TMP"
rm -f "$TMP"
echo "Sauvegarde horaire configurée."
