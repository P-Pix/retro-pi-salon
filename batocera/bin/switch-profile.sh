#!/usr/bin/env bash
set -Eeuo pipefail
SCRIPT_DIR="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
export INSTALL_DIR="${INSTALL_DIR:-$(dirname "$SCRIPT_DIR")}"
source "$SCRIPT_DIR/lib.sh"

DO_REBOOT=1
NAME=''
while [[ $# -gt 0 ]]; do
    case "$1" in
        --no-reboot) DO_REBOOT=0; shift ;;
        -h|--help)
            echo 'Usage: switch-profile.sh NOM [--no-reboot]'
            exit 0
            ;;
        *)
            [[ -z "$NAME" ]] || die "Argument inattendu: $1"
            NAME="$1"
            shift
            ;;
    esac
done

[[ -n "$NAME" ]] || die 'Nom de profil manquant.'
assert_profile_name "$NAME"
profile_exists "$NAME" || die "Profil inexistant: $NAME"
require_real_root
require_batocera

CURRENT="$(active_profile)"
if [[ "$CURRENT" == "$NAME" ]]; then
    log "Le profil $NAME est déjà actif."
    exit 0
fi

acquire_lock
trap release_lock EXIT

if [[ -n "$CURRENT" ]]; then
    assert_profile_name "$CURRENT"
    profile_exists "$CURRENT" || die "Le profil actif $CURRENT n'existe plus."
    [[ -L "$SAVES_LINK" ]] || die "$SAVES_LINK n'est pas un lien symbolique. Bascule annulée."
    ACTUAL="$(saves_target)"
    EXPECTED="$(readlink -f "$(profile_saves_dir "$CURRENT")")"
    [[ "$ACTUAL" == "$EXPECTED" ]] || die "Le lien de sauvegardes ne correspond pas au profil actif. Attendu: $EXPECTED, actuel: $ACTUAL"
fi

sync
replace_saves_link "$NAME"
sync
release_lock
trap - EXIT
log "Profil actif changé: $NAME"

if [[ "$DO_REBOOT" -eq 1 ]]; then
    request_reboot "Redémarrage après activation de $NAME."
fi
