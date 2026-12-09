#!/bin/bash
set -e
[ "$(id -u)" -eq 0 ] && { echo "Lancez sans sudo."; exit 1; }
DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
for s in 01_logiciels.sh 02_dossiers_icones.sh 03_raccourcis_labwc.sh 04_optimisation.sh 05_sauvegarde.sh 06_notice_demarrage.sh; do
  echo "===== $s ====="
  bash "$DIR/$s"
done
echo "Terminé. Redémarrez avec : sudo reboot"
