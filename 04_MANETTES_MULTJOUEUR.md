# Plusieurs manettes Xbox en même temps

## Choix de connexion

### Une ou deux manettes : Bluetooth

C'est la solution la plus simple :

1. mets la manette à jour depuis une Xbox ou l'application officielle Xbox Accessories sur Windows ;
2. active le Bluetooth dans Batocera ;
3. lance la recherche de manettes ;
4. maintiens le bouton d'appairage de la manette ;
5. sélectionne-la ;
6. configure les boutons dans EmulationStation.

Répète l'opération pour chaque manette.

### Trois ou quatre manettes : adaptateur radio ou USB conseillé

Plusieurs manettes Bluetooth peuvent fonctionner, mais un salon chargé en Wi-Fi 2,4 GHz peut créer des déconnexions. Pour un multijoueur régulier :

- utilise l'adaptateur sans fil Xbox compatible, si Batocera reconnaît ton modèle ;
- ou relie les manettes en USB à un hub alimenté ;
- ou mélange Bluetooth et USB.

Le projet Linux `xone` prend en charge l'adaptateur sans fil Xbox et plusieurs appareils, mais Batocera fournit ses propres pilotes. N'installe pas manuellement un module noyau conçu pour une autre distribution dans Batocera sauf si la documentation de ta version l'exige.

## Hub USB

Choisis un hub :

- alimenté séparément ;
- USB 3.0 ou 2.0 de bonne qualité ;
- avec suffisamment d'espace entre les ports ;
- sans alimenter le Pi par retour de courant.

Les manettes ne consomment pas énormément, mais l'écran tactile, le SSD et plusieurs périphériques peuvent dépasser le budget USB du Pi.

## Affectation des joueurs

Dans Batocera :

1. ouvre les réglages des manettes ;
2. configure chaque manette ;
3. vérifie l'ordre Joueur 1, Joueur 2, Joueur 3, Joueur 4 ;
4. lance un jeu multijoueur simple ;
5. vérifie que chaque manette contrôle un port différent.

L'ordre peut changer après une reconnexion Bluetooth. Pour une soirée, connecte les manettes dans le même ordre et évite de les éteindre entre les jeux.

## Consoles à plusieurs manettes

- NES/SNES/Mega Drive/PS1 : généralement simple ;
- N64 : quatre manettes possibles selon le jeu ;
- GameCube : jusqu'à quatre pads émulés ;
- Wii : les jeux demandant une Wiimote, un pointeur ou le MotionPlus ne sont pas tous adaptés à une manette Xbox ;
- DS : la majorité des jeux est solo ; le multijoueur local DS émulé n'est pas un objectif de ce package.

## Wiimote et pointeur Wii

Une manette Xbox peut émuler :

- boutons A/B/1/2 ;
- croix directionnelle ;
- Nunchuk analogique ;
- pointeur via stick droit ;
- gestes simples mappés sur des boutons.

Elle ne reproduit pas naturellement :

- la précision d'une Wiimote pointée vers l'écran ;
- certains mouvements rapides ;
- le MotionPlus complexe ;
- les accessoires spécifiques.

Pour les jeux qui en dépendent, ajoute une vraie Wiimote et une barre infrarouge USB compatible Dolphin.

## Problèmes fréquents

### Une seule manette contrôle plusieurs joueurs

- efface l'affectation automatique ;
- réassigne chaque joueur ;
- vérifie que les manettes n'utilisent pas toutes le même profil virtuel.

### Déconnexions Bluetooth

- éloigne le Pi du répartiteur HDMI et des câbles USB 3 mal blindés ;
- passe le Wi-Fi en 5 GHz ;
- utilise un adaptateur Bluetooth USB déporté ou un câble USB ;
- désactive les périphériques Bluetooth inutiles.

### Latence

- active le mode Jeu sur la TV ;
- désactive l'interpolation d'image ;
- évite un récepteur Bluetooth caché derrière du métal ;
- utilise un câble USB pour les jeux de rythme ou très exigeants.

## Contrôleur de maintenance

Garde un petit clavier sans fil ou USB. Il reste utile pour :

- entrer une clé Wi-Fi ;
- utiliser SSH localement ;
- quitter un émulateur mal configuré ;
- réparer une affectation de manette.
