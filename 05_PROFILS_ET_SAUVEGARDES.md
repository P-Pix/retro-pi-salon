# Profils utilisateurs et sauvegardes séparées

## Principe

Les jeux et BIOS sont partagés afin de ne pas dupliquer des centaines de gigaoctets. Seul le dossier de sauvegardes change avec le profil actif.

```text
/userdata/roms                    partagé
/userdata/bios                    partagé
/userdata/system                 partagé
/userdata/profiles/joueur1/saves séparé
/userdata/profiles/joueur2/saves séparé
/userdata/profiles/invite/saves  séparé
/userdata/saves -> /userdata/profiles/<profil-actif>/saves
```

Batocera continue d'utiliser son chemin habituel `/userdata/saves`. Le script ne modifie donc pas chaque émulateur individuellement.

## Limite volontaire

Les favoris, thèmes, captures d'écran, comptes RetroAchievements et réglages globaux restent partagés. Le package sépare les sauvegardes de jeu et les états de sauvegarde présents sous `/userdata/saves`.

Certains émulateurs très particuliers pourraient conserver une partie de leurs données dans leur propre dossier de configuration. Le diagnostic et les sauvegardes couvrent le schéma Batocera standard ; vérifie un jeu important avant de considérer l'isolation comme absolue.

## Création des profils

Avant l'installation, modifie :

```text
batocera/config/profiles.txt
```

Exemple :

```text
guillaume
alex
invite
```

Puis exécute l'installation.

Pour ajouter un profil plus tard :

```bash
cd /userdata/system/diy-retro-pi
bash bin/create-profile.sh nouveau_joueur
```

L'entrée correspondante est créée dans le menu Ports.

## Changement de profil à la manette

Dans EmulationStation :

1. ouvre **Ports** ;
2. sélectionne `Profil - <nom>` ;
3. le script vérifie le profil ;
4. il bascule le lien de sauvegardes ;
5. il synchronise le disque ;
6. la console redémarre ;
7. le profil choisi devient actif.

Le redémarrage est volontaire : il garantit qu'aucun émulateur ne garde encore l'ancien dossier ouvert.

## Connaître le profil actif

```bash
cd /userdata/system/diy-retro-pi
bash bin/list-profiles.sh
```

Ou lance **Profils - Diagnostic** dans Ports.

## Sauvegarder tous les profils

```bash
cd /userdata/system/diy-retro-pi
bash bin/backup-profiles.sh
```

L'archive est créée dans :

```text
/userdata/backups/diy-retro-pi/
```

Depuis Windows :

```text
\\BATOCERA\share\backups\diy-retro-pi
```

Copie régulièrement les archives sur un autre disque. Une sauvegarde située uniquement sur le même SSD n'est pas une vraie protection matérielle.

## Restaurer

1. copie l'archive dans `/userdata/backups/diy-retro-pi/` ;
2. connecte-toi en SSH ;
3. exécute :

```bash
cd /userdata/system/diy-retro-pi
bash bin/restore-profiles.sh /userdata/backups/diy-retro-pi/profiles-AAAAmmjj-HHMMSS.tar.gz --reboot
```

Le script :

- vérifie que l'archive ne contient pas de chemin absolu ou `..` ;
- sauvegarde l'état actuel ;
- extrait dans un dossier temporaire ;
- conserve l'ancien dossier sous un nom daté ;
- rétablit le profil actif ;
- régénère les entrées Ports.

## Revenir à un dossier de sauvegardes normal

```bash
cd /userdata/system/diy-retro-pi
bash uninstall.sh
```

Le script sauvegarde les profils puis transforme les sauvegardes du profil actif en dossier `/userdata/saves` normal. Les autres profils et leurs archives sont conservés, sauf option explicite de purge.

## Bonnes pratiques

- ne change jamais de profil pendant un jeu ;
- quitte proprement l'émulateur avant d'éteindre ;
- effectue une sauvegarde avant mise à jour de Batocera ;
- teste une restauration avec une petite sauvegarde non critique ;
- conserve au moins deux copies sur deux supports physiques ;
- ne modifie pas manuellement le lien `/userdata/saves` sans comprendre le mécanisme.
