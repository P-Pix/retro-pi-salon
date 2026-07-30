#!/usr/bin/env bash
set -Eeuo pipefail
SCRIPT_DIR="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
export INSTALL_DIR="${INSTALL_DIR:-$(dirname "$SCRIPT_DIR")}"
source "$SCRIPT_DIR/lib.sh"

require_real_root
[[ -d "$PROFILE_ROOT" ]] || die "Aucun dossier de profils: $PROFILE_ROOT"
mkdir -p "$BACKUP_DIR"

acquire_lock
trap release_lock EXIT

STAMP="$(timestamp)"
ARCHIVE="$BACKUP_DIR/profiles-$STAMP.tar.gz"
TEMP="$ARCHIVE.tmp"

log "Création de $ARCHIVE"
tar -czf "$TEMP" -C "$RETRO_ROOT" "$(basename "$PROFILE_ROOT")"
mv -f "$TEMP" "$ARCHIVE"
if command -v sha256sum >/dev/null 2>&1; then
    sha256sum "$ARCHIVE" > "$ARCHIVE.sha256"
fi
sync
release_lock
trap - EXIT
log "Sauvegarde terminée: $ARCHIVE"
printf '%s\n' "$ARCHIVE"
