# Mode avancé Raspberry Pi OS

## Pourquoi ce mode existe

Le mode principal Batocera privilégie l'interface console et la stabilité. Raspberry Pi OS peut être utile pour :

- expérimenter un vrai bureau à deux écrans ;
- placer une fenêtre melonDS sur la TV et une autre sur l'écran tactile ;
- tester des projets ARM64 qui ne sont pas intégrés à Batocera ;
- lancer des outils RPG Maker hors EasyRPG.

Il ne remplace pas Batocera pour une console simple et ne rend pas Wii U/Xbox 360/PS3 subitement jouables.

## Support de démarrage séparé conseillé

Utilise une seconde microSD ou un second SSD. Ne transforme pas ton installation Batocera fonctionnelle en poste de compilation expérimental.

- support 1 : Batocera, usage quotidien ;
- support 2 : Raspberry Pi OS 64 bits, essais ;
- sauvegardes communes copiées manuellement, pas montées en écriture simultanément.

## Installation de base

Dans le dossier `rpios-experimental/` :

```bash
sudo bash install-base.sh
```

Le script installe uniquement les outils disponibles dans les dépôts de la distribution, sans ajouter de dépôt opaque et sans modifier le firmware.

## Installation de melonDS ARM64

```bash
sudo bash install-melonds-arm64.sh
```

Le script interroge la release GitHub officielle, recherche un AppImage Linux ARM64/AArch64 et refuse de télécharger un binaire x86-64. Si aucune release correspondante n'existe, il s'arrête au lieu de compiler une branche non vérifiée.

## Vrai double écran DS

Objectif :

- TV : écran supérieur ;
- écran local : écran inférieur tactile.

Étapes manuelles nécessaires :

1. relie la TV à un micro-HDMI ;
2. relie l'écran tactile au second micro-HDMI ;
3. relie l'USB tactile ;
4. choisis « étendre le bureau », pas dupliquer ;
5. place les écrans dans le panneau d'affichage ;
6. mappe le tactile vers le petit écran ;
7. configure melonDS avec ses fenêtres/options d'affichage disponibles dans la version installée ;
8. place les fenêtres et active le plein écran au besoin ;
9. teste la précision du tactile ;
10. sauvegarde la configuration.

Le support multi-fenêtre de melonDS et les options exactes évoluent. Le package n'écrit pas de coordonnées d'écran fixes, car elles seraient fausses pour la majorité des écrans.

## Mappage tactile sous X11

Lorsque Raspberry Pi OS utilise une session X11, identifie les appareils :

```bash
xinput list
xrandr --query
```

Puis mappe le tactile au nom exact de la sortie :

```bash
xinput map-to-output "NOM_DU_TACTILE" HDMI-2
```

Sous Wayland, utilise les réglages du bureau ou les mécanismes du compositeur. `xinput` ne pilote pas nativement les clients Wayland.

## Émulateurs expérimentaux

### PS2

Play! possède du code ARM64 et peut être compilé/testé, mais sa compatibilité n'atteint pas PCSX2 et Batocera Pi 5 ne fournit aucun émulateur PS2. Le package ne propose pas de script « one-click » qui donnerait une fausse impression de compatibilité.

- <https://purei.org/>
- <https://github.com/jpd002/Play->

### PS3

RPCS3 a publié des travaux ARM64 et a montré des essais sur Raspberry Pi 5. Les compromis sont extrêmes et les pilotes graphiques peuvent poser problème. C'est une démonstration technique, pas une cible de salon.

- <https://rpcs3.net/blog/2024/09/18/rpcs3-arma-gonna-tell-ya/>
- <https://rpcs3.net/download>

### 3DS

Azahar dispose de builds Android ARM64, mais son automatisation Linux ARM64 et l'accès GPU sur les SBC restent en évolution. Batocera indique actuellement 0/2 émulateur 3DS disponible pour Pi 5.

- <https://github.com/azahar-emu/azahar>

### Wii U

Cemu ne fournit pas de support Linux ARM64 officiel utilisable comme base stable. Ne suis pas un fork ancien présenté comme « Cemu Pi » sans vérifier sa date, son code et ses limites.

### Xbox

- xemu : projet PC original Xbox, mais pas une cible Batocera Pi 5 fiable ;
- Xenia : téléchargements officiels Windows x64, Linux annoncé ultérieurement ;
- Xbox One/Series : aucune solution générale Pi.

## RPG Maker avancé

Pour XP/VX/VX Ace, consulte mkxp-z :

```text
https://github.com/mkxp-z/mkxp-z
```

Compile uniquement une release identifiée et conserve le journal. Chaque jeu peut demander des dépendances ou scripts différents.

Pour MV/MZ, demande si possible à l'auteur une version web ou Linux ARM64. N'essaie pas de faire fonctionner un runtime NW.js x86-64 par simple renommage.

## Retour au système stable

Le mode avancé doit rester séparé. Si un essai casse :

1. éteins le Pi ;
2. remets le support Batocera ;
3. démarre ;
4. restaure une archive de profils si nécessaire.
