#!/usr/bin/env bash
set -Eeuo pipefail
SCRIPT_DIR="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
export INSTALL_DIR="${INSTALL_DIR:-$SCRIPT_DIR}"
source "$SCRIPT_DIR/bin/lib.sh"

PURGE_PROFILES=0
if [[ "${1:-}" == '--purge-profiles' ]]; then
    PURGE_PROFILES=1
elif [[ $# -gt 0 ]]; then
    die 'Usage: uninstall.sh [--purge-profiles]'
fi

require_real_root
[[ -L "$SAVES_LINK" ]] || die "$SAVES_LINK n'est pas un lien symbolique; rien n'a été modifié."
ACTIVE="$(active_profile)"
assert_profile_name "$ACTIVE"
TARGET="$(profile_saves_dir "$ACTIVE")"
[[ -d "$TARGET" ]] || die "Sauvegardes du profil actif absentes: $TARGET"

BACKUP_ARCHIVE="$(bash "$SCRIPT_DIR/bin/backup-profiles.sh" | tail -n 1)"
log "Archive de sécurité: $BACKUP_ARCHIVE"

acquire_lock
trap release_lock EXIT

TEMP="${RETRO_ROOT}/.saves-uninstall.$$"
rm -rf "$TEMP"
cp -a "$TARGET" "$TEMP"
rm -f "$SAVES_LINK"
mv "$TEMP" "$SAVES_LINK"

if [[ -d "$PORTS_DIR" ]]; then
    while IFS= read -r file; do
        if grep -Fq "$GENERATED_MARKER" "$file" 2>/dev/null; then
            rm -f "$file"
        fi
    done < <(find "$PORTS_DIR" -maxdepth 1 -type f -name '*.sh' -print)
fi

if [[ "$PURGE_PROFILES" -eq 1 ]]; then
    rm -rf "$PROFILE_ROOT"
    log 'Dossier de profils supprimé après création de l’archive.'
else
    log "Les autres profils sont conservés dans $PROFILE_ROOT."
fi
sync
release_lock
trap - EXIT
log "$SAVES_LINK est redevenu un dossier normal contenant les sauvegardes de $ACTIVE."
log "Le dossier d'installation $INSTALL_DIR peut maintenant être supprimé manuellement."
