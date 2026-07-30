# Installation du module Batocera

Copie ce dossier de façon à obtenir :

```text
/userdata/system/diy-retro-pi/install.sh
/userdata/system/diy-retro-pi/bin/lib.sh
/userdata/system/diy-retro-pi/config/profiles.txt
```

Puis :

```bash
ssh root@batocera.local
cd /userdata/system/diy-retro-pi
bash install.sh --reboot
```

L'installation est idempotente : une seconde exécution ajoute les profils manquants sans remigrer un lien de sauvegardes déjà valide.

Avant de lancer :

- quitte tous les jeux ;
- vérifie que `/userdata` a suffisamment d'espace ;
- modifie `config/profiles.txt` ;
- ne déplace pas manuellement `/userdata/saves`.

Maintenance :

```bash
bash bin/verify-install.sh
bash bin/diagnostic.sh
bash bin/backup-profiles.sh
bash bin/create-profile.sh nouveau
bash bin/switch-profile.sh nouveau --no-reboot
```
