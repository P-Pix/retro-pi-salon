#!/usr/bin/env bash
set -Eeuo pipefail
SCRIPT_DIR="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
export INSTALL_DIR="${INSTALL_DIR:-$(dirname "$SCRIPT_DIR")}"
source "$SCRIPT_DIR/lib.sh"

DO_REBOOT=0
ARCHIVE=''
while [[ $# -gt 0 ]]; do
    case "$1" in
        --reboot) DO_REBOOT=1; shift ;;
        -h|--help)
            echo 'Usage: restore-profiles.sh ARCHIVE.tar.gz [--reboot]'
            exit 0
            ;;
        *)
            [[ -z "$ARCHIVE" ]] || die "Argument inattendu: $1"
            ARCHIVE="$1"
            shift
            ;;
    esac
done

[[ -n "$ARCHIVE" ]] || die 'Archive manquante.'
[[ -f "$ARCHIVE" ]] || die "Archive introuvable: $ARCHIVE"
require_real_root

if [[ -f "$ARCHIVE.sha256" ]] && command -v sha256sum >/dev/null 2>&1; then
    (cd "$(dirname "$ARCHIVE")" && sha256sum -c "$(basename "$ARCHIVE.sha256")") || die 'Somme SHA-256 incorrecte.'
fi

LISTING="$(tar -tzf "$ARCHIVE")" || die 'Archive illisible.'
if printf '%s\n' "$LISTING" | grep -Eq '(^/|(^|/)\.\.(/|$))'; then
    die 'Archive refusée: chemin absolu ou traversée de répertoire.'
fi
if printf '%s\n' "$LISTING" | grep -Ev '^(profiles)(/|$)' | grep -q .; then
    die 'Archive refusée: elle contient autre chose que le dossier profiles.'
fi

VERBOSE_LISTING="$(tar -tvzf "$ARCHIVE")" || die 'Archive illisible.'
if printf '%s\n' "$VERBOSE_LISTING" | awk 'substr($1,1,1) != "-" && substr($1,1,1) != "d" { found=1 } END { exit(found ? 0 : 1) }'; then
    die 'Archive refusée: liens, périphériques ou entrées spéciales interdits.'
fi

if [[ -e "$SAVES_LINK" && ! -L "$SAVES_LINK" ]]; then
    die "$SAVES_LINK est un dossier réel; restauration annulée pour éviter un écrasement."
fi

mkdir -p "$BACKUP_DIR"
TMPDIR="$BACKUP_DIR/restore-$((RANDOM + 1000))-$(timestamp)"
mkdir -p "$TMPDIR"
cleanup() {
    rm -rf "$TMPDIR" 2>/dev/null || true
    release_lock
}
trap cleanup EXIT

tar -xzf "$ARCHIVE" -C "$TMPDIR"
[[ -d "$TMPDIR/profiles" ]] || die "L'archive ne contient pas profiles/."

# Validate profile directory names before moving anything.
PROFILE_COUNT=0
while IFS= read -r dir; do
    name="$(basename "$dir")"
    assert_profile_name "$name"
    [[ -d "$dir/saves" ]] || die "Le profil $name ne contient pas de dossier saves."
    PROFILE_COUNT=$((PROFILE_COUNT + 1))
done < <(find "$TMPDIR/profiles" -mindepth 1 -maxdepth 1 -type d ! -name '.*' -print)
[[ "$PROFILE_COUNT" -gt 0 ]] || die "Aucun profil dans l'archive."

RESTORED_ACTIVE=''
if [[ -f "$TMPDIR/profiles/.active" ]]; then
    RESTORED_ACTIVE="$(head -n 1 "$TMPDIR/profiles/.active" | tr -d '\r\n')"
fi
if ! validate_profile_name "$RESTORED_ACTIVE" || [[ ! -d "$TMPDIR/profiles/$RESTORED_ACTIVE/saves" ]]; then
    RESTORED_ACTIVE="$(find "$TMPDIR/profiles" -mindepth 1 -maxdepth 1 -type d ! -name '.*' -print | sed 's#^.*/##' | sort | head -n 1)"
    warn "Profil actif absent ou invalide; utilisation de $RESTORED_ACTIVE."
fi

# Create an independent backup before the replacement.
if [[ -d "$PROFILE_ROOT" ]]; then
    bash "$INSTALL_DIR/bin/backup-profiles.sh" >/dev/null
fi

acquire_lock
OLD_PROFILE_ROOT="${PROFILE_ROOT}.before-restore-$(timestamp)"
if [[ -d "$PROFILE_ROOT" ]]; then
    mv "$PROFILE_ROOT" "$OLD_PROFILE_ROOT"
fi
mv "$TMPDIR/profiles" "$PROFILE_ROOT"
rm -f "$SAVES_LINK"
ln -s "$(profile_saves_dir "$RESTORED_ACTIVE")" "$SAVES_LINK"
set_active_profile_file "$RESTORED_ACTIVE"
sync
release_lock

bash "$INSTALL_DIR/bin/generate-ports.sh"
bash "$INSTALL_DIR/bin/verify-install.sh"
log "Profils restaurés. Ancien dossier conservé: $OLD_PROFILE_ROOT"

trap - EXIT
rm -rf "$TMPDIR"
if [[ "$DO_REBOOT" -eq 1 ]]; then
    request_reboot 'Redémarrage après restauration.'
fi
