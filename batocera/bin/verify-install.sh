#!/usr/bin/env bash
set -Eeuo pipefail
SCRIPT_DIR="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
export INSTALL_DIR="${INSTALL_DIR:-$(dirname "$SCRIPT_DIR")}"
source "$SCRIPT_DIR/lib.sh"

PAUSE=0
[[ "${1:-}" == '--pause' ]] && PAUSE=1
ERRORS=0

check_ok() { printf '[OK] %s\n' "$*"; }
check_fail() { printf '[ECHEC] %s\n' "$*" >&2; ERRORS=$((ERRORS + 1)); }
check_warn() { printf '[ATTENTION] %s\n' "$*" >&2; }

[[ -d "$INSTALL_DIR" ]] && check_ok "Dossier d'installation: $INSTALL_DIR" || check_fail "Dossier d'installation absent: $INSTALL_DIR"
[[ -d "$PROFILE_ROOT" ]] && check_ok "Dossier de profils présent" || check_fail "Dossier de profils absent"

ACTIVE="$(active_profile)"
if [[ -n "$ACTIVE" ]] && validate_profile_name "$ACTIVE"; then
    check_ok "Profil actif: $ACTIVE"
else
    check_fail 'Profil actif absent ou invalide'
fi

if [[ -n "$ACTIVE" ]] && validate_profile_name "$ACTIVE" && profile_exists "$ACTIVE"; then
    check_ok "Sauvegardes du profil actif présentes"
else
    check_fail "Dossier de sauvegardes du profil actif absent"
fi

if [[ -L "$SAVES_LINK" ]]; then
    TARGET="$(saves_target)"
    EXPECTED=''
    if [[ -n "$ACTIVE" ]] && validate_profile_name "$ACTIVE"; then
        EXPECTED="$(readlink -f "$(profile_saves_dir "$ACTIVE")" 2>/dev/null || true)"
    fi
    if [[ -n "$TARGET" && "$TARGET" == "$EXPECTED" ]]; then
        check_ok "$SAVES_LINK pointe vers $TARGET"
    else
        check_fail "Lien de sauvegardes incorrect. Actuel: ${TARGET:-cassé}; attendu: ${EXPECTED:-inconnu}"
    fi
else
    check_fail "$SAVES_LINK n'est pas un lien symbolique"
fi

PROFILE_COUNT=0
if [[ -d "$PROFILE_ROOT" ]]; then
    while IFS= read -r dir; do
        name="$(basename "$dir")"
        if validate_profile_name "$name" && [[ -d "$dir/saves" ]]; then
            PROFILE_COUNT=$((PROFILE_COUNT + 1))
        else
            check_warn "Entrée de profil ignorée: $dir"
        fi
    done < <(find "$PROFILE_ROOT" -mindepth 1 -maxdepth 1 -type d ! -name '.*' -print)
fi
[[ "$PROFILE_COUNT" -gt 0 ]] && check_ok "$PROFILE_COUNT profil(s) valide(s)" || check_fail 'Aucun profil valide'

if [[ -d "$PORTS_DIR" ]]; then
    GENERATED_COUNT="$(grep -lF "$GENERATED_MARKER" "$PORTS_DIR"/*.sh 2>/dev/null | wc -l | tr -d ' ')"
    [[ "$GENERATED_COUNT" -gt 0 ]] && check_ok "$GENERATED_COUNT entrée(s) Ports générée(s)" || check_warn 'Aucune entrée Ports générée'
else
    check_warn "Dossier Ports absent: $PORTS_DIR"
fi

[[ -d "$BACKUP_DIR" ]] && check_ok "Dossier de sauvegarde présent" || check_warn "Dossier de sauvegarde absent"

if [[ "$ERRORS" -eq 0 ]]; then
    printf '\nInstallation valide.\n'
else
    printf '\nInstallation invalide: %s erreur(s).\n' "$ERRORS" >&2
fi

if [[ "$PAUSE" -eq 1 && "${RETRO_TEST_MODE:-0}" != '1' ]]; then
    printf '\nAppuie sur Entrée pour revenir au menu.\n'
    read -r _ || true
fi
exit "$ERRORS"
