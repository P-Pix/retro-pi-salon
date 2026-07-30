# Rapport de validation du package

Date de validation : **30 juillet 2026**.

## Tests automatisés exécutés

Le script `tools/self-test.sh` crée une arborescence Batocera temporaire puis vérifie :

1. la syntaxe de tous les fichiers Bash avec `bash -n` ;
2. la migration d'un ancien dossier `/userdata/saves` sans perte ;
3. la récupération automatique d'un verrou obsolète après interruption ;
4. le passage d'un profil à un autre et l'isolement des sauvegardes ;
5. la création d'une archive, sa somme SHA-256 et sa restauration ;
6. le rejet d'une archive contenant un lien symbolique ;
7. l'import d'un projet RPG Maker 2000/2003 vers EasyRPG ;
8. le contrôle global de l'installation ;
9. la désinstallation en retransformant le profil actif en dossier de sauvegardes normal.

Résultat final : **9 tests sur 9 réussis**.

## Validation du livrable

- encodage UTF-8 contrôlé ;
- aucun marqueur `TODO` ou `FIXME` laissé dans le package ;
- permissions exécutables appliquées aux scripts `.sh` ;
- manifeste SHA-256 généré pour chaque fichier ;
- intégrité de l'archive ZIP vérifiée avec `unzip -t` ;
- nouveau test complet exécuté après extraction du ZIP.

## Ce qui n'a pas pu être validé dans l'environnement de construction

- branchement réel d'un Raspberry Pi 5 ;
- EDID du répartiteur HDMI et du petit écran choisi ;
- précision du tactile sous Batocera ;
- appairage de plusieurs modèles de manettes Xbox ;
- performances jeu par jeu de Dolphin, melonDS, PPSSPP ou des cœurs N64 ;
- exécution du script PowerShell sur un PC Windows ;
- disponibilité future d'un AppImage melonDS Linux ARM64 dans la release officielle.

Le package privilégie donc des vérifications préalables, des sauvegardes et des arrêts explicites plutôt que des modifications silencieuses.
