#!/usr/bin/env bash
# Common helpers for DIY Retro Pi. This file is sourced by the other scripts.

RETRO_ROOT="${RETRO_ROOT:-/userdata}"
INSTALL_DIR="${INSTALL_DIR:-${RETRO_ROOT}/system/diy-retro-pi}"
PROFILE_ROOT="${PROFILE_ROOT:-${RETRO_ROOT}/profiles}"
SAVES_LINK="${SAVES_LINK:-${RETRO_ROOT}/saves}"
PORTS_DIR="${PORTS_DIR:-${RETRO_ROOT}/roms/ports}"
BACKUP_DIR="${BACKUP_DIR:-${RETRO_ROOT}/backups/diy-retro-pi}"
LOG_DIR="${LOG_DIR:-${RETRO_ROOT}/system/logs/diy-retro-pi}"
ACTIVE_FILE="${ACTIVE_FILE:-${PROFILE_ROOT}/.active}"
LOCK_DIR="${LOCK_DIR:-${RETRO_ROOT}/system/.diy-retro-pi-profile.lock}"
GENERATED_MARKER='# DIY_RETRO_PI_GENERATED=1'

now() {
    date '+%Y-%m-%d %H:%M:%S'
}

timestamp() {
    date '+%Y%m%d-%H%M%S'
}

log() {
    printf '[%s] %s\n' "$(now)" "$*"
}

warn() {
    printf '[%s] AVERTISSEMENT: %s\n' "$(now)" "$*" >&2
}

die() {
    printf '[%s] ERREUR: %s\n' "$(now)" "$*" >&2
    exit 1
}

require_real_root() {
    if [[ "${RETRO_TEST_MODE:-0}" == '1' || "${RETRO_ALLOW_NON_ROOT:-0}" == '1' ]]; then
        return 0
    fi
    if [[ "$RETRO_ROOT" == '/userdata' && "$(id -u)" -ne 0 ]]; then
        die 'Ce script doit être exécuté en root sur Batocera.'
    fi
}

require_batocera() {
    if [[ "${RETRO_TEST_MODE:-0}" == '1' ]]; then
        return 0
    fi
    if [[ ! -f /etc/batocera-release && ! -d /userdata/system ]]; then
        die "Batocera n'a pas été détecté. Utilise le dossier rpios-experimental sous Raspberry Pi OS."
    fi
}

validate_profile_name() {
    local name="${1:-}"
    [[ "$name" =~ ^[A-Za-z0-9][A-Za-z0-9_-]{0,31}$ ]]
}

assert_profile_name() {
    local name="${1:-}"
    validate_profile_name "$name" || die "Nom de profil invalide: '$name'. Utilise 1 à 32 caractères: lettres, chiffres, tiret, underscore."
}

profile_dir() {
    local name="$1"
    assert_profile_name "$name"
    printf '%s/%s\n' "$PROFILE_ROOT" "$name"
}

profile_saves_dir() {
    local name="$1"
    printf '%s/saves\n' "$(profile_dir "$name")"
}

active_profile() {
    if [[ -f "$ACTIVE_FILE" ]]; then
        head -n 1 "$ACTIVE_FILE" | tr -d '\r\n'
    fi
}

set_active_profile_file() {
    local name="$1"
    local temp
    assert_profile_name "$name"
    mkdir -p "$PROFILE_ROOT"
    temp="${ACTIVE_FILE}.tmp.$$"
    printf '%s\n' "$name" > "$temp"
    mv -f "$temp" "$ACTIVE_FILE"
}

profile_exists() {
    local name="$1"
    [[ -d "$(profile_saves_dir "$name")" ]]
}

saves_target() {
    if [[ -L "$SAVES_LINK" ]]; then
        readlink -f "$SAVES_LINK" 2>/dev/null || true
    fi
}

expected_target_for_active() {
    local name
    name="$(active_profile)"
    if [[ -n "$name" ]] && validate_profile_name "$name"; then
        profile_saves_dir "$name"
    fi
}

assert_target_is_profile_saves() {
    local target="$1"
    local canonical_root canonical_target
    [[ -e "$target" || -L "$target" ]] || die "La cible de sauvegardes n'existe pas: $target"
    canonical_root="$(readlink -f "$PROFILE_ROOT")"
    canonical_target="$(readlink -f "$target")"
    case "$canonical_target" in
        "$canonical_root"/*/saves) ;;
        *) die "Cible de sauvegardes hors du dossier de profils: $canonical_target" ;;
    esac
}

replace_saves_link() {
    local name="$1"
    local target
    assert_profile_name "$name"
    target="$(profile_saves_dir "$name")"
    mkdir -p "$target"

    if [[ -e "$SAVES_LINK" && ! -L "$SAVES_LINK" ]]; then
        die "$SAVES_LINK est un dossier réel. Sauvegarde-le et relance l'installateur au lieu de le remplacer manuellement."
    fi

    rm -f "$SAVES_LINK"
    ln -s "$target" "$SAVES_LINK"
    set_active_profile_file "$name"
}

acquire_lock() {
    local previous_pid=''
    mkdir -p "$PROFILE_ROOT" "$(dirname "$LOCK_DIR")"

    if mkdir "$LOCK_DIR" 2>/dev/null; then
        printf '%s\n' "$$" > "$LOCK_DIR/pid"
        return 0
    fi

    if [[ -f "$LOCK_DIR/pid" ]]; then
        previous_pid="$(head -n 1 "$LOCK_DIR/pid" 2>/dev/null | tr -cd '0-9')"
    fi

    # A power loss must not block profile switching forever. Recover only when
    # the recorded process no longer exists; otherwise another operation is live.
    if [[ -z "$previous_pid" || ! -d "/proc/$previous_pid" ]]; then
        warn "Verrou obsolète supprimé: $LOCK_DIR"
        rm -rf "$LOCK_DIR"
        mkdir "$LOCK_DIR" 2>/dev/null || die "Impossible de recréer le verrou: $LOCK_DIR"
        printf '%s\n' "$$" > "$LOCK_DIR/pid"
        return 0
    fi

    die "Une autre opération de profils semble en cours (PID $previous_pid): $LOCK_DIR"
}

release_lock() {
    rm -rf "$LOCK_DIR" 2>/dev/null || true
}

load_profiles() {
    local file="$1"
    local line cleaned count=0
    [[ -f "$file" ]] || die "Fichier de profils introuvable: $file"
    while IFS= read -r line || [[ -n "$line" ]]; do
        line="${line%%#*}"
        cleaned="$(printf '%s' "$line" | sed 's/^[[:space:]]*//;s/[[:space:]]*$//')"
        [[ -n "$cleaned" ]] || continue
        assert_profile_name "$cleaned"
        printf '%s\n' "$cleaned"
        count=$((count + 1))
    done < "$file"
    [[ "$count" -gt 0 ]] || die "Aucun profil valide dans $file"
}

is_dir_empty() {
    local dir="$1"
    [[ -d "$dir" ]] || return 0
    [[ -z "$(find "$dir" -mindepth 1 -maxdepth 1 -print -quit 2>/dev/null)" ]]
}

request_reboot() {
    local message="${1:-Redémarrage demandé.}"
    log "$message"
    sync
    if [[ "${RETRO_TEST_MODE:-0}" == '1' ]]; then
        log 'Mode test: redémarrage ignoré.'
        return 0
    fi
    sleep 2
    if command -v systemctl >/dev/null 2>&1; then
        systemctl reboot
    else
        reboot
    fi
}

quote_shell() {
    printf '%q' "$1"
}
