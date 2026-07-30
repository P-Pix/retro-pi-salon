# Jeux, BIOS, firmwares et légalité

## Ce package installe uniquement des outils

Il ne contient aucun contenu commercial. Les émulateurs sont des logiciels distincts des jeux et firmwares qu'ils reproduisent.

## Règle simple

Utilise :

- les copies de sauvegarde de jeux que tu possèdes ;
- les BIOS et firmwares extraits de tes propres consoles ;
- les homebrews, démos et jeux libres dont la licence autorise l'utilisation ;
- les fangames distribués légalement par leurs auteurs.

Les règles exactes dépendent du pays, des mesures techniques de protection et de la licence du contenu. En cas de doute, conserve le support original et vérifie la législation applicable.

## Ce qu'il ne faut pas faire

- télécharger un « full set » commercial ;
- partager les BIOS d'une console ;
- inclure des clés de chiffrement dans un dépôt ou une archive ;
- acheter une carte remplie de jeux dont le vendeur ne possède pas les droits ;
- demander au script de contourner une protection ;
- distribuer un fangame ou ses ressources sans l'accord de l'auteur.

## Formats de stockage

Batocera documente les extensions acceptées pour chaque système. Le format CHD peut réduire la taille de certains jeux CD sans perte, mais convertis toujours depuis ta propre extraction et conserve une copie vérifiée de l'original.

## BIOS manquant

Quand Batocera signale un BIOS manquant :

1. ouvre le vérificateur de BIOS ;
2. note le nom exact et la somme demandée ;
3. extrais le fichier depuis ton matériel ;
4. copie-le dans `/userdata/bios` ;
5. relance la vérification.

Ne renomme pas un fichier différent pour faire disparaître l'avertissement : l'émulateur peut démarrer puis corrompre une sauvegarde ou se comporter de manière imprévisible.

## Sauvegardes de jeux et sauvegardes de progression

Ne confonds pas :

- la copie du jeu, placée dans `/userdata/roms` ;
- la progression du joueur, placée dans `/userdata/saves` et séparée par ce package ;
- les états instantanés, dépendants de la version de l'émulateur ;
- les cartes mémoire virtuelles ;
- les données NAND/firmware de certaines consoles.

Après une grosse mise à jour d'émulateur, une sauvegarde interne au jeu est généralement plus robuste qu'un ancien save state.

## Sources officielles

- Batocera — ajout des jeux et BIOS : <https://wiki.batocera.org/add_games_bios>
- Batocera — systèmes et formats : <https://wiki.batocera.org/systems>
- Dolphin — extraction de jeux/firmwares : <https://dolphin-emu.org/docs/guides/>
- RPCS3 — démarrage légal : <https://rpcs3.net/quickstart>
- xemu — documentation : <https://xemu.app/docs/>
- Xenia — dumping : <https://xenia.jp/wiki/faq/quickstart/dumping/>
