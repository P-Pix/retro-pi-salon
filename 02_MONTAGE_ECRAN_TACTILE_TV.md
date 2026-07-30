# Écran tactile près du joueur et TV à distance

## Montage recommandé : duplication matérielle

Place le Raspberry Pi, l'écran tactile et les manettes près du canapé. Seul un câble HDMI long part vers la TV.

```text
Prise secteur près du canapé
  ├── alimentation 27 W du Pi
  ├── alimentation de l'écran si nécessaire
  └── alimentation du répartiteur HDMI

Pi 5 micro-HDMI
  └── câble micro-HDMI vers HDMI court
       └── répartiteur HDMI 1x2
            ├── HDMI court -> écran tactile
            └── HDMI 3 à 10 m -> TV

Pi 5 USB
  └── câble USB -> port tactile de l'écran
```

## Pourquoi utiliser un répartiteur HDMI

Batocera est conçu comme une console plein écran. Séparer l'écran supérieur DS sur la TV et l'écran inférieur dans une seconde fenêtre impose un bureau Linux, une gestion multi-écran et des scripts spécifiques à chaque émulateur.

Le répartiteur :

- présente un seul écran logique à Batocera ;
- affiche exactement la même image sur les deux écrans ;
- permet au tactile USB de pointer sur l'image affichée ;
- évite les fenêtres qui changent de place après une mise à jour ;
- fonctionne pour tous les émulateurs, pas seulement la DS.

## Spécifications de l'écran local

Choisis de préférence :

- 7 à 10,1 pouces ;
- tactile capacitif multipoint ;
- entrée HDMI standard ou mini-HDMI ;
- liaison USB distincte pour le tactile ;
- capacité à accepter du 1280×720 ou 1920×1080 en entrée ;
- alimentation dédiée possible ;
- support ou coque stable utilisable sur une table basse.

Un écran DSI officiel fonctionne très bien à courte distance du Pi, mais la duplication HDMI et le calibrage sont moins universels. Pour ce montage précis, un écran HDMI + USB est plus simple.

## Spécifications du répartiteur

Évite les câbles passifs en Y. Choisis un vrai répartiteur alimenté avec :

- une entrée et deux sorties simultanées ;
- gestion EDID ;
- prise en charge 1080p60 au minimum ;
- si possible un commutateur de copie d'EDID ou un mode 1080p fixe ;
- HDCP transparent, même si les émulateurs n'en ont pas besoin ;
- alimentation USB séparée.

## Résolution conseillée

Commence à **1280×720, 60 Hz**. C'est un bon compromis entre :

- compatibilité du petit écran ;
- lisibilité sur la TV ;
- charge graphique du Pi ;
- stabilité EDID.

Une fois le système stable, tu peux tester 1920×1080. La résolution de sortie du menu n'oblige pas les émulateurs lourds à rendre en haute résolution interne.

## Réglage Nintendo DS

Dans les options du système DS :

1. sélectionne une disposition où les deux écrans sont visibles ;
2. mets l'écran tactile en bas ou à droite ;
3. conserve un rapport d'aspect correct ;
4. désactive les bordures trop larges ;
5. vérifie le tactile dans le menu du jeu avant de commencer une partie ;
6. garde un stylet capacitif à bout souple pour les jeux précis.

La TV montrera elle aussi les deux écrans. C'est la contrepartie du montage fiable et sans gestion multi-fenêtre.

## Microphone DS

Certains jeux demandent de souffler ou parler. Trois solutions :

- bouton de microphone émulé mappé dans l'émulateur ;
- microphone USB reconnu par l'émulateur ;
- contournement spécifique au jeu si l'émulateur le propose.

Teste ce point avant de démarrer un jeu qui en dépend fortement.

## Câble long vers la TV

- jusqu'à environ 5 m en 1080p : un bon câble passif suffit souvent ;
- entre 5 et 10 m : choisis un câble certifié de bonne qualité ;
- au-delà : préfère un câble HDMI actif ou optique ;
- évite de faire passer le câble sous une zone où il sera écrasé ;
- prévois un serre-câble près du Pi pour ne pas arracher le micro-HDMI.

## Dépannage rapide

### La TV fonctionne mais pas l'écran local

- vérifie l'alimentation du répartiteur ;
- échange les sorties HDMI ;
- force 720p60 ;
- vérifie que l'écran accepte bien le signal sélectionné.

### L'image fonctionne mais pas le tactile

- le câble USB doit transporter les données, pas uniquement l'alimentation ;
- change de port USB ;
- lance `batocera/bin/diagnostic.sh` ;
- teste le tactile dans le menu puis dans l'émulateur DS.

### Le point touché est décalé

- supprime les modes avec mise à l'échelle différente ;
- force le même rapport d'aspect sur l'écran local ;
- désactive le zoom/overscan de la TV et de l'écran ;
- teste 720p avant 1080p.

## Mode avancé à deux écrans distincts

`11_MODE_AVANCE_RPIOS.md` décrit un second système Raspberry Pi OS permettant d'expérimenter melonDS avec deux sorties indépendantes. Ce n'est pas le mode principal, car il demande un réglage manuel du bureau, du tactile et des fenêtres.
