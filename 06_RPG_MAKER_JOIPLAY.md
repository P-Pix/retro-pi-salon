# Jeux RPG Maker, EasyRPG et JoiPlay

## Point important

**JoiPlay est une application Android.** Elle n'est pas un paquet natif Batocera et son installation n'est pas intégrée au système principal de ce package.

Les jeux « jouables avec JoiPlay sur téléphone » ne sont pas tous basés sur la même version de RPG Maker. Le moteur d'origine détermine la solution sur Raspberry Pi.

## Compatibilité par génération

| Moteur du jeu | Solution Raspberry Pi | Niveau |
|---|---|---:|
| RPG Maker 2000 | EasyRPG Player dans Batocera | Recommandé |
| RPG Maker 2003 | EasyRPG Player dans Batocera | Recommandé |
| RPG Maker XP | mkxp-z sur Raspberry Pi OS, selon scripts/plugins | Expérimental |
| RPG Maker VX | mkxp-z, compatibilité variable | Expérimental |
| RPG Maker VX Ace | mkxp-z, compatibilité variable | Expérimental |
| RPG Maker MV | moteur HTML5/NW.js ; adaptation ARM64 parfois possible | Manuel/variable |
| RPG Maker MZ | moteur HTML5/NW.js ; adaptation ARM64 parfois possible | Manuel/variable |
| Jeu protégé, chiffré ou très modifié | dépend du jeu et des droits de distribution | Souvent impossible sans version compatible fournie par l'auteur |

## Identifier un jeu RPG Maker 2000/2003

Dans le dossier du jeu, recherche notamment :

```text
RPG_RT.ldb
RPG_RT.lmt
RPG_RT.ini
```

La présence de `RPG_RT.ldb` et `RPG_RT.lmt` indique généralement un projet 2000/2003 compatible à tester avec EasyRPG.

## Import automatique EasyRPG

Copie le dossier du jeu sur Batocera, par exemple dans `/userdata/imports/MonJeu`, puis exécute :

```bash
cd /userdata/system/diy-retro-pi
bash bin/rpgmaker-import.sh /userdata/imports/MonJeu
```

Le script :

- vérifie la présence des fichiers 2000/2003 ;
- refuse les dossiers qui ressemblent à XP/VX/MV/MZ au lieu de faire croire qu'ils fonctionneront ;
- copie le jeu dans `/userdata/roms/easyrpg/<nom>.easyrpg` ;
- ne modifie pas le dossier source.

Rafraîchis ensuite la liste des jeux dans Batocera.

## RPG Maker XP/VX/VX Ace avec mkxp-z

Projet officiel : <https://github.com/mkxp-z/mkxp-z>

mkxp-z réimplémente l'environnement Ruby/Game.exe de plusieurs versions de RPG Maker. La compatibilité dépend de :

- la version de RGSS ;
- la présence de scripts Win32 spécifiques ;
- bibliothèques externes ;
- codecs audio/vidéo ;
- fichiers chiffrés ;
- modifications faites par l'auteur du fangame.

Le dossier `rpios-experimental/` ne compile pas automatiquement mkxp-z, car une construction « universelle » risquerait de casser à la prochaine évolution de Raspberry Pi OS ou du jeu. Le guide avancé donne les liens officiels et une méthode prudente.

## RPG Maker MV/MZ

Ces jeux sont généralement basés sur HTML5/JavaScript et NW.js. Une version Windows peut embarquer un runtime x86-64 inutilisable directement sur Pi. Lorsque l'auteur fournit les fichiers web non chiffrés, il est parfois possible de lancer le projet dans Chromium ARM64, mais :

- les plugins peuvent exiger NW.js ;
- les chemins de fichiers peuvent être sensibles à la casse ;
- la sauvegarde peut utiliser une API différente ;
- un projet distribué uniquement sous forme Windows n'est pas automatiquement portable.

La meilleure solution est une version Linux ARM64 ou web fournie par l'auteur.

## Installer Android et JoiPlay sur le Pi

C'est techniquement envisageable avec une image Android communautaire pour Raspberry Pi, mais ce package ne l'automatise pas :

- Android n'est pas le système principal officiel du Raspberry Pi ;
- le support GPU, audio, tactile et Bluetooth dépend de l'image ;
- il faudrait redémarrer sur un autre système ;
- les mises à jour peuvent casser l'environnement ;
- JoiPlay et ses plugins doivent être téléchargés depuis leurs sources officielles et respecter la licence du jeu.

Source officielle JoiPlay : <https://joiplay.net/>

Pour rester « tout Raspberry Pi » tout en gardant Batocera stable, la solution propre serait un **second support de démarrage Android** réservé à JoiPlay. Ce n'est pas aussi transparent qu'une application intégrée à Batocera.

## Sauvegardes RPG Maker

EasyRPG dans Batocera utilise les dossiers gérés par le système et profite donc du gestionnaire de profils. Pour mkxp-z, Chromium ou Android, vérifie séparément l'emplacement des sauvegardes avant de considérer les profils comme isolés.

## Conseils pour les fangames

- conserve l'archive originale du jeu ;
- vérifie la version du moteur avant toute conversion ;
- ne remplace pas les fichiers de l'auteur par des DLL trouvées au hasard ;
- consulte la documentation du fangame ;
- préfère une version Linux/web officielle lorsqu'elle existe ;
- teste sur une copie du dossier.
