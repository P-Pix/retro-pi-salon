# Guide complet d'installation de Batocera

## 1. Préparer le matériel

Installe dans cet ordre :

1. le refroidissement actif sur le Raspberry Pi 5 ;
2. le HAT M.2 et le SSD, si tu utilises un SSD NVMe ;
3. le Pi dans son boîtier ;
4. le câble micro-HDMI vers le répartiteur ;
5. l'écran tactile et la TV ;
6. l'USB du tactile ;
7. le réseau Ethernet de préférence ;
8. l'alimentation en dernier.

N'alimente pas l'écran tactile depuis le Pi s'il consomme fortement. Utilise son alimentation dédiée ou un hub USB alimenté.

## 2. Télécharger uniquement l'image officielle

- Batocera : <https://batocera.org/download>
- Raspberry Pi Imager : <https://www.raspberrypi.com/software/>

Choisis l'image **Raspberry Pi 5 / BCM2712**. N'utilise pas une image Raspberry Pi 4.

## 3. Flasher la carte ou le SSD

Avec Raspberry Pi Imager, Balena Etcher ou l'outil indiqué par Batocera :

1. sélectionne l'image téléchargée ;
2. sélectionne le bon support ;
3. vérifie deux fois sa capacité et son nom ;
4. écris l'image ;
5. laisse l'outil vérifier l'écriture ;
6. éjecte proprement le support.

Le script de ce package ne flashe jamais un disque : une erreur de sélection détruirait les données d'un autre disque.

## 4. Premier démarrage

Le premier démarrage agrandit la partition utilisateur et peut durer davantage qu'un démarrage normal.

Dans le menu principal :

- règle la langue sur français ;
- règle le fuseau sur `Europe/Paris` ;
- donne un nom simple à la machine, par exemple `RETROPI` ;
- configure le réseau ;
- active ou vérifie SSH ;
- règle la sortie audio HDMI de la TV ;
- force d'abord une résolution commune de **1280 × 720 à 60 Hz** si le répartiteur ou l'écran se comporte mal.

## 5. Copier le package depuis un PC Windows

Méthode graphique :

1. ouvre l'Explorateur de fichiers ;
2. saisis `\\BATOCERA\share\system` ;
3. crée le dossier `diy-retro-pi` ;
4. copie à l'intérieur **le contenu du dossier `batocera/`** du ZIP ;
5. tu dois obtenir `\\BATOCERA\share\system\diy-retro-pi\install.sh`.

Méthode automatisée : ouvre PowerShell dans le dossier du ZIP et exécute :

```powershell
Set-ExecutionPolicy -Scope Process Bypass
.\host\copy_to_batocera.ps1
```

Le script copie les fichiers puis affiche la commande SSH à lancer.

## 6. Copier depuis Linux ou macOS

```bash
bash host/copy_to_batocera.sh batocera.local
```

## 7. Modifier les profils avant installation

Édite :

```text
batocera/config/profiles.txt
```

Un profil par ligne, uniquement lettres non accentuées, chiffres, tiret et underscore. Exemple :

```text
guillaume
joueur2
invite
```

Les noms sont techniques. Les scripts de menu utilisent ces mêmes noms.

## 8. Exécuter l'installateur

Connecte-toi au Pi :

```bash
ssh root@batocera.local
```

Sur une installation neuve sans sécurité renforcée, l’utilisateur SSH est `root` et le mot de passe par défaut est `linux`. Aucun caractère ne s’affiche pendant la saisie du mot de passe. Une fois l’installation terminée, active **Paramètres système > Sécurité > Forcer la sécurité** et remplace ce mot de passe. Ne publie jamais le port SSH du Pi sur Internet.

Puis :

```bash
cd /userdata/system/diy-retro-pi
bash install.sh --reboot
```

L'installateur :

- vérifie le système ;
- sauvegarde `/userdata/saves` s'il existe ;
- crée `/userdata/profiles/<profil>/saves` ;
- active le premier profil ;
- génère les entrées du menu Ports ;
- crée les outils de maintenance ;
- redémarre si `--reboot` est indiqué.

## 9. Vérifier l'installation

Après le redémarrage :

```bash
ssh root@batocera.local
cd /userdata/system/diy-retro-pi
bash bin/verify-install.sh
bash bin/diagnostic.sh
```

Le diagnostic est également disponible dans le menu **Ports**.

## 10. Ajouter les jeux

Depuis Windows :

```text
\\BATOCERA\share\roms\nes
\\BATOCERA\share\roms\snes
\\BATOCERA\share\roms\gb
\\BATOCERA\share\roms\gbc
\\BATOCERA\share\roms\gba
\\BATOCERA\share\roms\n64
\\BATOCERA\share\roms\nds
\\BATOCERA\share\roms\gamecube
\\BATOCERA\share\roms\wii
\\BATOCERA\share\roms\psx
\\BATOCERA\share\roms\psp
\\BATOCERA\share\roms\easyrpg
```

Utilise le menu Batocera pour mettre à jour la liste des jeux.

## 11. Ajouter les BIOS

Copie uniquement les fichiers nécessaires issus de ton propre matériel dans :

```text
\\BATOCERA\share\bios
```

Dans Batocera, lance la vérification des BIOS manquants. Ne renomme pas les fichiers au hasard : le nom et la somme de contrôle doivent correspondre à la documentation du système.

## 12. Régler les émulateurs

Commence avec les paramètres par défaut. Modifie uniquement les systèmes problématiques :

- N64 : essaye l'émulateur alternatif proposé par Batocera si un jeu a des défauts ;
- DS : utilise une disposition verticale ou côte à côte lisible sur l'écran local ;
- PSP : résolution 1× ou 2× selon le jeu ;
- GameCube/Wii : Vulkan, résolution native 1×, désactive les améliorations coûteuses ;
- Wii : mappe la Wiimote émulée sur la manette Xbox seulement pour les jeux compatibles avec ce type de contrôle.

## 13. Mettre Batocera à jour

Avant toute mise à jour importante :

```bash
cd /userdata/system/diy-retro-pi
bash bin/backup-profiles.sh
```

Après mise à jour :

```bash
bash bin/verify-install.sh
```

Ne mets pas à jour la veille d'une soirée de jeu. Conserve au moins une archive de profils et une image fonctionnelle du support de démarrage.
