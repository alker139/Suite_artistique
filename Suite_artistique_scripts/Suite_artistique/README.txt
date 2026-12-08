SUITE_ARTISTIQUE — MODE D'EMPLOI

Placez tous ces fichiers dans ~/Suite_artistique.

Pour installer/configurer le poste graphique :
  bash setup_graphisme.sh

Pour envoyer le projet sur GitHub :
  bash git_connect.sh

Dépôt configuré :
  git@github.com:alker139/Suite_artistique.git

Lancez les scripts sans sudo : ils demandent sudo si nécessaire.
git_connect.sh doit être lancé depuis le dossier racine du projet.
Si le dépôt GitHub contient déjà un README ou d'autres fichiers, le premier push
peut être refusé : ne forcez pas le push, demandez de l'aide pour fusionner.
Attention : le module d'optimisation désactive ModemManager, triggerhappy,
avahi-daemon et dphys-swapfile. Vérifiez que vous n'en avez pas besoin.
