#!/bin/bash
# À lancer depuis le dossier racine du projet.
set -e
REMOTE="git@github.com:alker139/Suite_artistique.git"
[ "$(id -u)" -eq 0 ] && { echo "Lancez sans sudo."; exit 1; }
if ! command -v git >/dev/null 2>&1; then
  sudo apt-get update
  sudo apt-get install -y git
fi
[ -d .git ] || git init
if git remote get-url origin >/dev/null 2>&1; then git remote set-url origin "$REMOTE"; else git remote add origin "$REMOTE"; fi
echo "Test de connexion SSH à GitHub..."
ssh -T git@github.com || { echo "Échec SSH : vérifiez que la clé publique est ajoutée à GitHub et que la clé privée est sur ce Raspberry Pi."; exit 1; }
git branch -M main
git add .
if git diff --cached --quiet; then echo "Aucun changement à enregistrer."; else git commit -m "Mise à jour du projet"; fi
git push -u origin main
echo "Synchronisation terminée."
