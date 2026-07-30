#!/usr/bin/env bash
set -Eeuo pipefail

HOST="${1:-batocera.local}"
USER_NAME="${2:-root}"
SCRIPT_DIR="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
PACKAGE_ROOT="$(dirname "$SCRIPT_DIR")"
SOURCE="$PACKAGE_ROOT/batocera"
REMOTE='/userdata/system/diy-retro-pi'

[[ -d "$SOURCE" ]] || { echo "Dossier source introuvable: $SOURCE" >&2; exit 1; }
command -v ssh >/dev/null 2>&1 || { echo 'ssh est requis.' >&2; exit 1; }
command -v scp >/dev/null 2>&1 || { echo 'scp est requis.' >&2; exit 1; }

printf 'Création du dossier distant sur %s...\n' "$HOST"
ssh "$USER_NAME@$HOST" "mkdir -p '$REMOTE'"
printf 'Copie des scripts...\n'
scp -r "$SOURCE"/. "$USER_NAME@$HOST:$REMOTE/"
ssh "$USER_NAME@$HOST" "find '$REMOTE' -type f -name '*.sh' -exec chmod 0755 {} +"
printf '\nCopie terminée. Pour installer :\n'
printf 'ssh %s@%s\n' "$USER_NAME" "$HOST"
printf "cd %s && bash install.sh --reboot\n" "$REMOTE"
