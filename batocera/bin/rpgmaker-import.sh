#!/usr/bin/env bash
set -Eeuo pipefail
SCRIPT_DIR="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
export INSTALL_DIR="${INSTALL_DIR:-$(dirname "$SCRIPT_DIR")}"
source "$SCRIPT_DIR/lib.sh"

require_real_root
require_batocera

[[ $# -ge 1 && $# -le 2 ]] || die 'Usage: rpgmaker-import.sh DOSSIER_SOURCE [NOM_DESTINATION]'
SOURCE="$1"
[[ -d "$SOURCE" ]] || die "Dossier source introuvable: $SOURCE"

has_file_ci() {
    local dir="$1" name="$2"
    find "$dir" -maxdepth 1 -type f -iname "$name" -print -quit | grep -q .
}

if has_file_ci "$SOURCE" 'RPG_RT.ldb' && has_file_ci "$SOURCE" 'RPG_RT.lmt'; then
    :
elif has_file_ci "$SOURCE" 'Game.ini'; then
    die "Ce dossier ressemble à RPG Maker XP/VX/VX Ace. EasyRPG ne le prend pas en charge; consulte 06_RPG_MAKER_JOIPLAY.md."
elif [[ -f "$SOURCE/package.json" || -f "$SOURCE/www/index.html" || -f "$SOURCE/index.html" ]]; then
    die "Ce dossier ressemble à RPG Maker MV/MZ ou à un projet web. L'import EasyRPG est réservé à 2000/2003."
else
    die "Fichiers RPG Maker 2000/2003 non détectés (RPG_RT.ldb et RPG_RT.lmt)."
fi

NAME="${2:-$(basename "$SOURCE")}"
NAME="$(printf '%s' "$NAME" | sed 's/[^A-Za-z0-9._ -]/_/g;s/^[ .-]*//;s/[ .]*$//')"
[[ -n "$NAME" ]] || die 'Nom de destination vide après nettoyage.'
case "$NAME" in
    *.easyrpg) ;;
    *) NAME="${NAME}.easyrpg" ;;
esac

DEST_ROOT="$RETRO_ROOT/roms/easyrpg"
DEST="$DEST_ROOT/$NAME"
mkdir -p "$DEST_ROOT"
[[ ! -e "$DEST" ]] || die "Destination déjà existante: $DEST"

TEMP="${DEST}.importing.$$"
rm -rf "$TEMP"
mkdir -p "$TEMP"
cp -a "$SOURCE"/. "$TEMP"/
mv "$TEMP" "$DEST"
sync
log "Jeu EasyRPG importé: $DEST"
log 'Rafraîchis la liste des jeux dans Batocera.'
