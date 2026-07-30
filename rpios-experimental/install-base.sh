#!/usr/bin/env bash
set -Eeuo pipefail

[[ "$(id -u)" -eq 0 ]] || { echo 'Exécute ce script avec sudo.' >&2; exit 1; }
ARCH="$(dpkg --print-architecture 2>/dev/null || uname -m)"
case "$ARCH" in
    arm64|aarch64) ;;
    *) echo "Architecture non prise en charge: $ARCH. Ce script cible Raspberry Pi OS 64 bits." >&2; exit 1 ;;
esac

if [[ -r /proc/device-tree/model ]]; then
    MODEL="$(tr -d '\0' < /proc/device-tree/model)"
    printf 'Machine détectée: %s\n' "$MODEL"
fi

export DEBIAN_FRONTEND=noninteractive
apt-get update

BASE_PACKAGES=(
    ca-certificates curl git jq unzip p7zip-full zstd
    build-essential cmake ninja-build pkg-config
    python3 python3-venv python3-pip
    x11-xserver-utils xinput
    libfuse2
)

AVAILABLE=()
for pkg in "${BASE_PACKAGES[@]}"; do
    if apt-cache show "$pkg" >/dev/null 2>&1; then
        AVAILABLE+=("$pkg")
    else
        printf 'Paquet de base absent, ignoré: %s\n' "$pkg"
    fi
done
if [[ "${#AVAILABLE[@]}" -gt 0 ]]; then
    apt-get install -y "${AVAILABLE[@]}"
fi

OPTIONAL=(retroarch mupen64plus-ui-console dolphin-emu ppsspp easyrpg-player scummvm)
TO_INSTALL=()
for pkg in "${OPTIONAL[@]}"; do
    if apt-cache show "$pkg" >/dev/null 2>&1; then
        TO_INSTALL+=("$pkg")
    else
        printf 'Émulateur non disponible dans ce dépôt, ignoré: %s\n' "$pkg"
    fi
done
if [[ "${#TO_INSTALL[@]}" -gt 0 ]]; then
    apt-get install -y "${TO_INSTALL[@]}"
fi

cat <<'EOF'

Installation de base terminée.
Aucun overclock ni dépôt tiers n'a été ajouté.
Consulte ../11_MODE_AVANCE_RPIOS.md pour le double écran et les limites.
EOF
