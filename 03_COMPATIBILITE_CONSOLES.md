# Compatibilité réelle sur Raspberry Pi 5

Cette matrice distingue la disponibilité d'un émulateur et la qualité réelle d'une console de salon. « Disponible » ne signifie pas que tous les jeux tournent à pleine vitesse.

## Légende

- **A — recommandé** : bon objectif pour une utilisation régulière.
- **B — variable** : beaucoup de jeux fonctionnent, mais réglages ou exceptions possibles.
- **C — expérimental** : intérêt technique, pas une fonction garantie du package.
- **D — non viable** : absent de Batocera Pi 5, architecture incompatible ou puissance insuffisante.

## Nintendo

| Système | Niveau | Solution principale | Notes |
|---|---:|---|---|
| Game & Watch / jeux LCD | A | RetroArch/MAME | Très léger. |
| NES / Famicom | A | RetroArch | Très bon. |
| Famicom Disk System | A | RetroArch | BIOS éventuel selon le cœur. |
| SNES / Super Famicom | A | RetroArch | Très bon. |
| Satellaview | A | RetroArch | Dépend du contenu et du format. |
| Game Boy | A | RetroArch | Très bon. |
| Game Boy Color | A | RetroArch | Très bon. |
| Game Boy Advance | A | RetroArch | Très bon. |
| Pokémon Mini | A | RetroArch | Très léger. |
| Virtual Boy | A | RetroArch | Contrôles à adapter. |
| Nintendo 64 | B | Mupen64Plus / libretro | Très jouable, quelques titres difficiles. |
| Nintendo 64DD | B | Mupen64Plus | Compatibilité variable. |
| Nintendo DS | B | melonDS/DeSmuME/DraStic selon Batocera | Tactile possible ; certains jeux demandent microphone ou stylet précis. |
| Nintendo GameCube | B | Dolphin | Pi 5 uniquement ; résolution 1× recommandée pour les jeux lourds. |
| Nintendo Wii | B | Dolphin | Performances variables ; une manette Xbox ne reproduit pas tous les gestes/pointeurs. |
| Nintendo 3DS | D pour le mode principal | Azahar existe, mais Batocera Pi 5 indique 0 émulateur disponible | Builds Linux ARM64 non distribués comme solution stable Pi ; GPU/pilotes et performances variables. |
| Nintendo Wii U | D | Cemu | Pas de support Linux ARM64 officiel adapté ; Pi insuffisant pour une console fiable. |
| Nintendo Switch | D | Aucun choix stable retenu | Pas de solution maintenable et suffisamment rapide sur Pi 5. |

## Sony

| Système | Niveau | Solution principale | Notes |
|---|---:|---|---|
| PlayStation / PS1 | A | PCSX-ReARMed, SwanStation ou DuckStation selon image | Très bon objectif. |
| PlayStation Portable / PSP | B | PPSSPP | Beaucoup de jeux très jouables ; utiliser 1×/2× selon le titre. |
| PlayStation 2 | C/D | Play! expérimental | Batocera Pi 5 indique 0 émulateur PS2 disponible. PCSX2 ne cible pas les SBC Pi. |
| PlayStation 3 | C technique, D pratique | RPCS3 ARM64 expérimental | Des démonstrations existent sur Pi 5, mais pas une expérience PS3 stable et générale. |
| PlayStation Vita | D | Vita3K hors cible | Pas de solution Pi 5 intégrée, stable et performante. |
| PlayStation 4 / 5 | D | — | Hors de portée du Pi 5. |

## Microsoft

| Système | Niveau | Solution principale | Notes |
|---|---:|---|---|
| Xbox originale | D | xemu hors cible Pi | xemu existe pour PC, mais aucune solution Batocera Pi 5 fiable n'est retenue. |
| Xbox 360 | D | Xenia | Les téléchargements officiels restent Windows x64 ; le site annonce Linux ultérieurement. Pi 5 est ARM. |
| Xbox One | D | — | Aucun émulateur généraliste mature à installer sur Pi 5. |
| Xbox Series | D | — | Aucun émulateur local généraliste pour Pi 5. |

## Autres systèmes utiles non demandés initialement

| Système | Niveau | Notes |
|---|---:|---|
| Master System / Mega Drive / Mega-CD | A | Très bon. |
| PC Engine / PC Engine CD | A/B | Très bon, BIOS possible pour le CD. |
| Neo-Geo | A/B | Très bon, selon le cœur et le BIOS. |
| Arcade 2D | A/B | Utiliser le romset correspondant au cœur. |
| Dreamcast | B | Batocera propose plusieurs émulateurs sur Pi 5 ; résultat variable. |
| Saturn | B/C | Certains jeux corrects, d'autres trop lourds. |
| ScummVM | A | Excellent pour les jeux d'aventure pris en charge. |
| DOS | A/B | DOSBox ; configuration variable selon le jeu. |
| EasyRPG | A | RPG Maker 2000/2003. |

## Réglages de base pour les systèmes lourds

### GameCube et Wii

- backend Vulkan en premier essai ;
- résolution interne 1× ;
- anti-aliasing désactivé ;
- améliorations graphiques désactivées ;
- fréquence CPU et options de saut d'images uniquement jeu par jeu ;
- refroidissement actif et absence de throttling.

### PSP

- résolution 1× pour les jeux exigeants ;
- 2× pour les jeux plus légers ;
- frameskip uniquement en dernier recours.

### N64

- teste le cœur par défaut ;
- change d'émulateur uniquement pour le jeu problématique ;
- évite un réglage global agressif qui casserait les autres jeux.

## Pourquoi le package ne force pas l'overclocking

L'overclocking varie selon la qualité de la puce, du refroidissement, de l'alimentation et du boîtier. Le package privilégie une machine stable. Un overclock instable peut corrompre les sauvegardes et le système de fichiers pour un gain parfois faible.

## Sources de référence

- Compatibilité Batocera : <https://batocera.org/compatibility.php>
- Systèmes Batocera : <https://wiki.batocera.org/systems>
- Dolphin : <https://dolphin-emu.org/>
- melonDS : <https://melonds.kuribo64.net/>
- PPSSPP : <https://www.ppsspp.org/>
- RPCS3 : <https://rpcs3.net/>
- Xenia : <https://xenia.jp/>
- Cemu : <https://github.com/cemu-project/Cemu>
- Azahar : <https://github.com/azahar-emu/azahar>
