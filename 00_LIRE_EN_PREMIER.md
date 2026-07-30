# À lire avant l'achat

## Réponse directe à ta contrainte « tout sur Raspberry Pi »

Oui pour une grande partie du rétrogaming. Non pour l'intégralité de la liste demandée.

Un Raspberry Pi 5 utilise un processeur ARM Cortex-A76. Certaines consoles récentes exigent des émulateurs x86-64, une carte graphique bien plus puissante ou une quantité de calcul que le Pi ne peut pas fournir. Ajouter 16 Go de RAM ne corrige pas cette limite : pour l'émulation, les performances du processeur, du GPU et du recompilateur sont déterminantes.

### Ce que tu peux raisonnablement construire

- une très bonne console NES, SNES, Game Boy, GBA et PS1 ;
- une bonne console N64, DS et PSP selon les jeux ;
- une console GameCube/Wii partielle avec réglages jeu par jeu ;
- un lecteur de jeux RPG Maker 2000/2003 avec EasyRPG ;
- une console multijoueur avec plusieurs manettes Xbox ;
- plusieurs profils qui partagent les jeux mais pas les sauvegardes ;
- un écran tactile local pour utiliser le stylet DS.

### Ce qui n'est pas fourni comme fonction fiable

- Nintendo 3DS : aucun émulateur 3DS n'est actuellement disponible dans Batocera pour l'architecture Pi 5 ; les builds Linux ARM64 d'Azahar restent un chantier distinct.
- Nintendo Wii U : Cemu n'offre pas de support Linux ARM64 officiel utilisable ici.
- Nintendo Switch : pas de solution stable, maintenable et suffisamment rapide pour Pi 5.
- PlayStation 2 : Batocera Pi 5 n'a pas d'émulateur PS2 disponible ; Play! est expérimental et sa compatibilité est limitée.
- PlayStation 3 : RPCS3 a démontré ARM64, y compris sur Pi 5, mais cela reste une démonstration technique à très basse résolution pour une petite sélection, pas une console PS3 de salon.
- PlayStation Vita, PS4 et PS5 : non viables sur Pi 5.
- Xbox originale : aucune solution Batocera Pi 5 fiable et performante.
- Xbox 360 : Xenia distribue officiellement des builds Windows x64 ; les builds Linux sont encore annoncés comme futurs, et le Pi est ARM.
- Xbox One et Xbox Series : aucun émulateur généraliste et mature à installer sur Pi.

## Les trois opérations qui resteront manuelles

1. Flasher Batocera sur le support de démarrage.
2. Copier tes propres jeux et les BIOS/firmwares légalement obtenus.
3. Appairer et tester les manettes et l'écran tactile.

Un script qui téléchargerait automatiquement des BIOS, clés ou jeux commerciaux serait à la fois peu fiable et juridiquement problématique ; ce package n'en contient donc aucun.

## Configuration recommandée

- Raspberry Pi 5 **8 Go** : les 16 Go ne donnent pas de gain significatif pour les émulateurs ciblés.
- refroidissement actif obligatoire ;
- alimentation officielle 27 W ;
- stockage SSD NVMe 1 To recommandé ;
- écran HDMI tactile capacitif 7 à 10,1 pouces, acceptant un signal 720p ou 1080p ;
- répartiteur HDMI alimenté avec gestion EDID ;
- câble HDMI long vers la TV ;
- deux à quatre manettes Xbox en Bluetooth, USB ou via adaptateur radio compatible ;
- petit clavier sans fil conservé pour la maintenance.

## Ordre de réalisation

1. Monte le Pi, le refroidissement et le SSD.
2. Place le Pi près de toi, pas derrière la TV.
3. Relie le Pi au répartiteur HDMI.
4. Relie le répartiteur à l'écran local et à la TV.
5. Relie l'USB tactile de l'écran au Pi.
6. Flashe Batocera.
7. Vérifie une première fois l'image et le son sans jeux.
8. Installe ce package.
9. Configure un profil et une seule manette.
10. Teste un jeu libre ou une copie légale simple.
11. Ajoute les autres manettes.
12. Teste la DS.
13. Ajoute progressivement les systèmes plus lourds.

## Critère d'arrêt utile

Si un jeu GameCube ou Wii reste lent après les réglages recommandés, n'enchaîne pas les scripts ou les pilotes trouvés au hasard. Il s'agit souvent d'une limite matérielle du Pi, pas d'une dépendance manquante.
