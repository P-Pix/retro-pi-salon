#!/usr/bin/env bash
set -Eeuo pipefail
SCRIPT_DIR="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
export INSTALL_DIR="${INSTALL_DIR:-$(dirname "$SCRIPT_DIR")}"
source "$SCRIPT_DIR/lib.sh"

ACTIVE="$(active_profile)"
printf 'Profil actif: %s\n' "${ACTIVE:-aucun}"
printf 'Cible /userdata/saves: %s\n' "$(saves_target)"
printf '\nProfils:\n'
if [[ -d "$PROFILE_ROOT" ]]; then
    while IFS= read -r dir; do
        name="$(basename "$dir")"
        size="$(du -sh "$dir/saves" 2>/dev/null | awk '{print $1}')"
        marker=' '
        [[ "$name" == "$ACTIVE" ]] && marker='*'
        printf '%s %-32s %s\n' "$marker" "$name" "${size:-0}"
    done < <(find "$PROFILE_ROOT" -mindepth 1 -maxdepth 1 -type d ! -name '.*' -print | sort)
fi
