#!/usr/bin/env bash
set -Eeuo pipefail
SCRIPT_DIR="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
export INSTALL_DIR="${INSTALL_DIR:-$(dirname "$SCRIPT_DIR")}"
source "$SCRIPT_DIR/lib.sh"

[[ $# -eq 1 ]] || die 'Usage: create-profile.sh NOM'
NAME="$1"
assert_profile_name "$NAME"
require_real_root
require_batocera

acquire_lock
trap release_lock EXIT
TARGET="$(profile_saves_dir "$NAME")"
if [[ -d "$TARGET" ]]; then
    log "Le profil existe déjà: $NAME"
else
    mkdir -p "$TARGET"
    log "Profil créé: $NAME"
fi

if [[ ! -e "$SAVES_LINK" && ! -L "$SAVES_LINK" ]]; then
    replace_saves_link "$NAME"
fi
release_lock
trap - EXIT

bash "$INSTALL_DIR/bin/generate-ports.sh"
log 'Entrée Ports générée.'
