#!/usr/bin/env bash
set -Eeuo pipefail

SCRIPT_DIR="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
export INSTALL_DIR="${INSTALL_DIR:-$SCRIPT_DIR}"
# shellcheck source=bin/lib.sh
source "$SCRIPT_DIR/bin/lib.sh"

PROFILES_FILE="$SCRIPT_DIR/config/profiles.txt"
DO_REBOOT=0

usage() {
    cat <<'EOF'
Usage: bash install.sh [--profiles FICHIER] [--reboot]

Installe le gestionnaire de profils sur Batocera sans télécharger de ROM/BIOS.
EOF
}

while [[ $# -gt 0 ]]; do
    case "$1" in
        --profiles)
            [[ $# -ge 2 ]] || die '--profiles exige un chemin.'
            PROFILES_FILE="$2"
            shift 2
            ;;
        --reboot)
            DO_REBOOT=1
            shift
            ;;
        -h|--help)
            usage
            exit 0
            ;;
        *)
            die "Option inconnue: $1"
            ;;
    esac
done

require_real_root
require_batocera
mkdir -p "$PROFILE_ROOT" "$BACKUP_DIR" "$PORTS_DIR" "$LOG_DIR" "$RETRO_ROOT/roms/easyrpg"

mapfile -t PROFILES < <(load_profiles "$PROFILES_FILE")
FIRST_PROFILE="${PROFILES[0]}"

log "Installation des profils: ${PROFILES[*]}"

acquire_lock
trap release_lock EXIT

if [[ -L "$SAVES_LINK" ]]; then
    EXISTING_TARGET="$(saves_target)"
    [[ -n "$EXISTING_TARGET" ]] || die "Le lien $SAVES_LINK est cassé."
    assert_target_is_profile_saves "$EXISTING_TARGET"
    CURRENT="$(active_profile)"
    if [[ -z "$CURRENT" ]]; then
        CURRENT="$(basename "$(dirname "$EXISTING_TARGET")")"
        assert_profile_name "$CURRENT"
        set_active_profile_file "$CURRENT"
    fi
    log "Installation existante détectée, profil actif: $CURRENT"
elif [[ -d "$SAVES_LINK" ]]; then
    PRE_BACKUP="$BACKUP_DIR/preinstall-saves-$(timestamp).tar.gz"
    log "Sauvegarde pré-installation: $PRE_BACKUP"
    tar -czf "$PRE_BACKUP.tmp" -C "$RETRO_ROOT" "$(basename "$SAVES_LINK")"
    mv -f "$PRE_BACKUP.tmp" "$PRE_BACKUP"
    if command -v sha256sum >/dev/null 2>&1; then
        sha256sum "$PRE_BACKUP" > "$PRE_BACKUP.sha256"
    fi

    FIRST_TARGET="$(profile_saves_dir "$FIRST_PROFILE")"
    if [[ -d "$FIRST_TARGET" ]]; then
        is_dir_empty "$FIRST_TARGET" || die "Le profil $FIRST_PROFILE contient déjà des sauvegardes. Migration automatique annulée."
        rmdir "$FIRST_TARGET"
    elif [[ -e "$FIRST_TARGET" ]]; then
        die "Cible de profil inattendue: $FIRST_TARGET"
    fi
    mkdir -p "$(dirname "$FIRST_TARGET")"
    mv "$SAVES_LINK" "$FIRST_TARGET"
    ln -s "$FIRST_TARGET" "$SAVES_LINK"
    set_active_profile_file "$FIRST_PROFILE"
    log "Sauvegardes existantes migrées vers le profil $FIRST_PROFILE."
elif [[ -e "$SAVES_LINK" ]]; then
    die "$SAVES_LINK existe mais n'est ni un dossier ni un lien symbolique."
else
    mkdir -p "$(profile_saves_dir "$FIRST_PROFILE")"
    ln -s "$(profile_saves_dir "$FIRST_PROFILE")" "$SAVES_LINK"
    set_active_profile_file "$FIRST_PROFILE"
    log "Nouveau dossier de sauvegardes créé pour $FIRST_PROFILE."
fi

for profile in "${PROFILES[@]}"; do
    mkdir -p "$(profile_saves_dir "$profile")"
done

ACTIVE="$(active_profile)"
if [[ -z "$ACTIVE" ]] || ! validate_profile_name "$ACTIVE" || ! profile_exists "$ACTIVE"; then
    warn "Profil actif invalide; retour à $FIRST_PROFILE."
    replace_saves_link "$FIRST_PROFILE"
fi

release_lock
trap - EXIT

bash "$SCRIPT_DIR/bin/generate-ports.sh"
bash "$SCRIPT_DIR/bin/verify-install.sh"

log 'Installation terminée.'
log "Profil actif: $(active_profile)"
log 'Les jeux et BIOS doivent être ajoutés séparément depuis tes propres supports.'

if [[ "$DO_REBOOT" -eq 1 ]]; then
    request_reboot 'Redémarrage pour appliquer proprement le profil actif.'
fi
