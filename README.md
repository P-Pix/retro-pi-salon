# Retro-Pi Salon complet — Raspberry Pi 5

**Version 1.0.0 — 30 juillet 2026**

Ce package transforme un Raspberry Pi 5 en console de salon avec une interface utilisable à la manette, un écran tactile placé près du joueur, plusieurs manettes Xbox et des profils de sauvegarde indépendants.

## Architecture retenue

Le système principal est **Batocera pour Raspberry Pi 5**. Il contient déjà EmulationStation, RetroArch et les émulateurs adaptés à la machine. Cela évite de compiler et maintenir manuellement des dizaines de bibliothèques.

Le montage tactile recommandé est volontairement simple et fiable :

```text
Raspberry Pi 5 placé près du canapé
        |
        | micro-HDMI -> HDMI
        v
Répartiteur HDMI 1 entrée / 2 sorties, alimenté, avec EDID
        |-----------------------------> TV, câble long
        |
        +-----------------------------> écran tactile local, câble court

Raspberry Pi USB ---------------------> prise tactile USB de l'écran local
```

La TV et l'écran local affichent la même image. Pour la Nintendo DS, les deux écrans de la console sont affichés dans Batocera ; tu touches l'écran inférieur sur l'écran local. Cette solution ne dépend pas d'un placement fragile de fenêtres sur deux moniteurs.

## Fonctions ajoutées par les scripts

Le dossier `batocera/` ajoute :

- des profils `joueur1`, `joueur2`, `invite`, modifiables avant installation ;
- un dossier de sauvegardes séparé pour chaque profil ;
- des entrées dans le menu **Ports** pour changer de profil à la manette ;
- une sauvegarde automatique avant toute migration ;
- des scripts de sauvegarde, restauration, diagnostic et désinstallation ;
- un importeur pour les jeux RPG Maker 2000/2003 compatibles EasyRPG ;
- des contrôles qui empêchent d'écraser silencieusement des sauvegardes existantes.

## Ce que le package ne contient pas

Il ne contient et ne télécharge :

- aucun jeu, ROM, ISO, CHD ou contenu commercial ;
- aucun BIOS, firmware, clé de chiffrement ou fichier extrait d'une console ;
- aucun émulateur abandonné redistribué depuis une source non officielle ;
- aucune promesse de faire fonctionner PS3, Xbox 360, Wii U ou Xbox One sur Pi 5.

Utilise uniquement tes propres jeux et les fichiers extraits de ton propre matériel.

## Résultat réaliste sur Raspberry Pi 5

| Niveau | Consoles principales |
|---|---|
| Très bon objectif | NES, SNES, Game Boy/Color, GBA, Mega Drive, PC Engine, PS1, arcade 2D, EasyRPG |
| Généralement bon | N64, DS, PSP, Dreamcast, Saturn selon les jeux |
| Jouable avec réglages et compromis | GameCube, Wii |
| Expérimental, non inclus au mode principal | 3DS ARM64 non officiellement distribuée pour Linux Pi, PS2 avec Play!, PS3 ARM64 de démonstration |
| Non viable comme console de salon Pi 5 | Wii U, Switch, PS2/PS3 exigeantes, PS Vita, Xbox, Xbox 360, Xbox One/Series |

La page officielle de compatibilité Batocera doit rester la référence lors d'une future mise à jour : <https://batocera.org/compatibility.php>

## Démarrage rapide

1. Lis `00_LIRE_EN_PREMIER.md`.
2. Achète le matériel indiqué dans `07_MATERIEL_ET_BUDGET.md`.
3. Monte l'écran comme dans `02_MONTAGE_ECRAN_TACTILE_TV.md`.
4. Installe Batocera en suivant `01_GUIDE_INSTALLATION_BATOCERA.md`.
5. Modifie éventuellement `batocera/config/profiles.txt`.
6. Copie le dossier `batocera` vers `/userdata/system/diy-retro-pi`.
7. Connecte-toi en SSH et exécute :

```bash
cd /userdata/system/diy-retro-pi
bash install.sh --reboot
```

8. Ajoute ensuite tes propres jeux et BIOS.
9. Dans **Ports**, choisis un profil de joueur puis lance un jeu.
10. Crée une première archive avec **Profils - Sauvegarder**.

## Arborescence

```text
retro-pi-salon-complet-2026/
├── 00_LIRE_EN_PREMIER.md
├── 01_GUIDE_INSTALLATION_BATOCERA.md
├── 02_MONTAGE_ECRAN_TACTILE_TV.md
├── 03_COMPATIBILITE_CONSOLES.md
├── 04_MANETTES_MULTJOUEUR.md
├── 05_PROFILS_ET_SAUVEGARDES.md
├── 06_RPG_MAKER_JOIPLAY.md
├── 07_MATERIEL_ET_BUDGET.md
├── 08_BIOS_ROM_LEGAL.md
├── 09_DEPANNAGE.md
├── 10_LIENS_OFFICIELS.md
├── 11_MODE_AVANCE_RPIOS.md
├── QA_REPORT.md
├── MANIFEST.sha256
├── batocera/
├── host/
├── rpios-experimental/
└── tools/
```

## Portée des tests

Les scripts sont testés sur une arborescence Batocera simulée et validés avec `bash -n`. Ils n'ont pas été exécutés sur ton Pi, ton écran, ton répartiteur HDMI ou tes manettes. Les réglages EDID, Bluetooth et tactiles dépendent toujours du matériel exact.
