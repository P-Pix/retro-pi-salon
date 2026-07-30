# Liste d'achat et budget indicatif

Prix indicatifs constatés sur le marché français/européen au **30 juillet 2026**. Ils peuvent varier fortement selon le stock, le vendeur, les promotions et les accessoires déjà possédés.

## Configuration recommandée

| Élément | Spécification conseillée | Fourchette |
|---|---|---:|
| Raspberry Pi 5 | 8 Go de RAM | 115 à 145 € |
| Alimentation | officielle USB-C 27 W | 14 à 20 € |
| Refroidissement | Active Cooler ou boîtier ventilé sérieux | 12 à 35 € |
| Boîtier | compatible Pi 5 + refroidissement + HAT choisi | 15 à 35 € |
| HAT M.2 | Raspberry Pi M.2 HAT+ ou équivalent fiable | 15 à 25 € |
| SSD NVMe | 1 To, endurance correcte | 55 à 95 € |
| Petit support de secours | microSD 32/64 Go pour dépannage | 8 à 15 € |
| Écran tactile | HDMI + USB, capacitif, 7 à 10,1 pouces | 65 à 140 € |
| Support d'écran | pied ou coque stable | 10 à 30 € |
| Répartiteur HDMI | alimenté, 1×2, EDID, 1080p60 minimum | 18 à 45 € |
| Câble Pi vers répartiteur | micro-HDMI vers HDMI, court | 8 à 15 € |
| Câble vers TV | HDMI 3 à 10 m selon la pièce | 12 à 50 € |
| Câble vers écran | HDMI court | 5 à 12 € |
| Câble tactile | USB avec données | 5 à 12 € |
| Hub USB | alimenté, si plusieurs périphériques | 20 à 45 € |
| Clavier de maintenance | mini clavier sans fil/USB | 20 à 40 € |
| Stylet | capacitif à bout souple | 5 à 12 € |

### Total hors manettes

- version SSD et écran correcte : **environ 370 à 620 €** ;
- version économique microSD 256 Go sans NVMe : **environ 270 à 430 €** ;
- les prix bas supposent que plusieurs câbles ou accessoires sont déjà disponibles.

## Manettes

| Élément | Fourchette unitaire |
|---|---:|
| Manette Xbox déjà possédée | 0 € |
| Manette Xbox sans fil neuve | 50 à 70 € |
| Câble USB suffisamment long | 8 à 18 € |
| Adaptateur sans fil Xbox | 25 à 40 € |
| Wiimote d'occasion | 15 à 35 € |
| Barre infrarouge USB compatible Dolphin | 20 à 40 € |

Avec quatre manettes neuves, ajoute approximativement **200 à 280 €**.

## Achats prioritaires

1. Raspberry Pi 5 8 Go.
2. Alimentation officielle 27 W.
3. Refroidissement actif.
4. Écran tactile HDMI + USB.
5. Répartiteur HDMI alimenté avec EDID.
6. Câbles adaptés à la pièce.
7. Stockage.
8. Hub USB alimenté si nécessaire.
9. Manettes supplémentaires.
10. Wiimote/barre IR uniquement pour les jeux Wii qui en ont besoin.

## Pourquoi 8 Go et non 16 Go

Les émulateurs ciblés ne sont généralement pas limités par la RAM au-delà de 8 Go. Les consoles impossibles sur Pi 5 le restent avec 16 Go, car la limite vient surtout du CPU ARM, du GPU et des recompilateurs disponibles.

## SSD ou microSD

### SSD NVMe recommandé

- démarrage et menus plus réactifs ;
- meilleure endurance ;
- espace suffisant pour les images disque légalement extraites ;
- sauvegardes et mises à jour plus rapides.

### microSD acceptable

- moins chère ;
- installation plus simple ;
- suffisante pour les consoles à cartouches ;
- plus lente et plus sensible à l'usure/coupures sauvages.

Une microSD 64 Go n'est pas adaptée à une grande collection de jeux CD/DVD. Évite de choisir un support uniquement selon la capacité annoncée : la fiabilité compte davantage.

## Écran : critères avant la marque

Vérifie dans la fiche produit :

- HDMI réel, pas uniquement DSI/GPIO ;
- USB tactile compatible Linux sans pilote propriétaire ;
- écran capacitif ;
- acceptation d'un signal 720p/1080p ;
- alimentation séparée possible ;
- câble tactile inclus ;
- documentation du fabricant ;
- possibilité de retour si l'EDID ou le tactile ne convient pas.

Exemples de familles de produits à comparer : Waveshare HDMI LCD, UPERFECT Raspberry Pi touch monitor, écrans HDMI capacitif 7 pouces de vendeurs spécialisés. Le package ne dépend pas d'un modèle unique.

## Liens d'achat et fabricants

- Raspberry Pi 5 officiel : <https://www.raspberrypi.com/products/raspberry-pi-5/>
- alimentation officielle : <https://www.raspberrypi.com/products/27w-power-supply/>
- Active Cooler : <https://www.raspberrypi.com/products/active-cooler/>
- M.2 HAT+ : <https://www.raspberrypi.com/products/m2-hat-plus/>
- SSD Raspberry Pi : <https://www.raspberrypi.com/products/ssd/>
- distributeurs français à comparer : <https://www.kubii.com/>, <https://www.gotronic.fr/>, <https://www.lextronic.fr/>, <https://www.ldlc.com/>
- Microsoft manettes Xbox : <https://www.xbox.com/fr-FR/accessories/controllers/xbox-wireless-controller>

## Éléments à ne pas acheter pour résoudre les consoles impossibles

- passer de 8 à 16 Go de RAM ;
- acheter une microSD « gaming » très chère ;
- un overclocking extrême ;
- un boîtier eGPU non pris en charge ;
- un adaptateur HDMI présenté comme accélérateur ;
- des « packs BIOS/ROM complets » vendus en ligne.

Aucun de ces achats ne transforme le Pi 5 en machine PS3/Xbox 360/Wii U fiable.
