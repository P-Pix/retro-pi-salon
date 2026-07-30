# Raspberry Pi OS — environnement expérimental

Ce dossier n'est pas le mode principal. Utilise un support de démarrage séparé.

## Installation

```bash
sudo bash install-base.sh
sudo bash install-melonds-arm64.sh
```

`install-base.sh` :

- vérifie l'architecture ARM64 ;
- installe les utilitaires de compilation et de diagnostic ;
- installe uniquement les émulateurs présents dans les dépôts Debian/Raspberry Pi OS ;
- ignore proprement les paquets absents ;
- ne modifie pas l'overclock, le firmware ou les dépôts APT.

`install-melonds-arm64.sh` :

- interroge la dernière release officielle GitHub ;
- cherche un AppImage Linux ARM64/AArch64 ;
- refuse les assets x86-64 ;
- s'arrête si aucun binaire approprié n'est publié.

Ce mode sert au vrai double écran DS et aux essais. Il ne fournit pas PS2/PS3/Wii U/Xbox.
