# Dépannage

## Commandes de diagnostic

```bash
ssh root@batocera.local
cd /userdata/system/diy-retro-pi
bash bin/verify-install.sh
bash bin/diagnostic.sh
```

Le diagnostic est enregistré dans :

```text
/userdata/system/logs/diy-retro-pi/
```

## La console ne démarre pas

1. débranche les périphériques USB non essentiels ;
2. vérifie l'alimentation 27 W ;
3. vérifie la carte/SSD sur un autre ordinateur ;
4. essaye la microSD de secours ;
5. vérifie que l'image flashée est bien celle du Pi 5 ;
6. retire temporairement le HAT NVMe si le démarrage échoue avant l'affichage.

## Éclair ou avertissement d'alimentation

- utilise l'alimentation officielle ;
- n'alimente pas l'écran depuis le Pi ;
- utilise un hub alimenté ;
- remplace le câble USB-C non conforme ;
- retire les périphériques un par un.

## Surchauffe ou ralentissement après quelques minutes

- vérifie que le ventilateur tourne ;
- contrôle la fixation du refroidisseur ;
- nettoie les entrées d'air ;
- ne ferme pas le Pi dans un meuble ;
- consulte la température dans le diagnostic ;
- désactive tout overclock avant d'accuser l'émulateur.

## Écran noir via le répartiteur

- branche d'abord uniquement l'écran local ;
- force 1280×720 60 Hz ;
- ajoute ensuite la TV ;
- permute les sorties ;
- vérifie le mode EDID du répartiteur ;
- alimente le répartiteur séparément ;
- remplace le câble long par un câble court pour isoler le problème.

## Pas de son sur la TV

- sélectionne explicitement la sortie HDMI ;
- vérifie que le répartiteur transmet l'audio ;
- désactive temporairement l'écran local pour tester ;
- vérifie le volume Batocera et celui de la TV ;
- évite les convertisseurs HDMI vers DVI.

## Le tactile ne répond pas

Dans le diagnostic, recherche un périphérique USB HID tactile. Puis :

- remplace le câble USB par un câble de données ;
- teste un autre port ;
- retire le hub ;
- teste l'écran sur un PC Linux ;
- vérifie que le tactile fonctionne dans le menu et pas uniquement dans le jeu ;
- utilise l'émulateur DS qui accepte le pointage/tactile dans ta version de Batocera.

## Le tactile est décalé

- force la même résolution et le même rapport d'aspect ;
- désactive l'overscan ;
- désactive le zoom du petit écran ;
- teste 720p ;
- vérifie que le répartiteur ne redimensionne pas différemment les deux sorties.

## Une manette Xbox ne se connecte pas

- mets à jour son firmware ;
- oublie l'ancien appairage ;
- redémarre Batocera ;
- rapproche la manette ;
- teste en USB ;
- vérifie si le modèle exige l'adaptateur sans fil plutôt que Bluetooth ;
- évite d'installer manuellement `xpadneo` ou `xone` dans Batocera sans documentation de la version.

## Plusieurs manettes se déconnectent

- utilise le Wi-Fi 5 GHz ;
- éloigne les câbles USB 3 du récepteur Bluetooth ;
- passe les manettes les plus éloignées en USB ;
- utilise un hub alimenté ;
- teste un adaptateur radio compatible ;
- connecte les manettes dans le même ordre.

## Un jeu GameCube/Wii est lent

- résolution interne 1× ;
- Vulkan ;
- anti-aliasing désactivé ;
- packs HD désactivés ;
- température correcte ;
- test d'un autre backend uniquement pour ce jeu ;
- accepte que certains titres dépassent les capacités du Pi 5.

## Le profil a changé mais les sauvegardes sont identiques

```bash
readlink -f /userdata/saves
cat /userdata/profiles/.active
```

Les deux doivent pointer vers le même profil. Lance :

```bash
bash /userdata/system/diy-retro-pi/bin/verify-install.sh
```

Vérifie aussi que l'émulateur stocke bien ses données dans le dossier standard Batocera.

## `/userdata/saves` n'est plus un lien

N'efface rien. Exécute :

```bash
bash /userdata/system/diy-retro-pi/bin/diagnostic.sh
```

Puis crée une copie complète de `/userdata/saves`. L'installateur refuse normalement de remplacer un dossier non attendu. Une réparation manuelle doit commencer par une sauvegarde.

## Restaurer les profils

```bash
bash /userdata/system/diy-retro-pi/bin/restore-profiles.sh \
  /userdata/backups/diy-retro-pi/profiles-AAAAMMJJ-HHMMSS.tar.gz --reboot
```

## Réinitialisation propre

```bash
bash /userdata/system/diy-retro-pi/uninstall.sh
```

Cela conserve les profils archivés. Réinstalle ensuite le package au lieu de modifier plusieurs liens à la main.
