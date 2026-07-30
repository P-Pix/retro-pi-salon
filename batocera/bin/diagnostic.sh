#!/usr/bin/env bash
set -Eeuo pipefail
SCRIPT_DIR="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
export INSTALL_DIR="${INSTALL_DIR:-$(dirname "$SCRIPT_DIR")}"
source "$SCRIPT_DIR/lib.sh"

PAUSE=0
[[ "${1:-}" == '--pause' ]] && PAUSE=1
mkdir -p "$LOG_DIR"
OUT="$LOG_DIR/diagnostic-$(timestamp).txt"

section() { printf '\n===== %s =====\n' "$1"; }
run_if() {
    local cmd="$1"
    shift
    if command -v "$cmd" >/dev/null 2>&1; then
        "$cmd" "$@" 2>&1 || true
    else
        printf '%s indisponible\n' "$cmd"
    fi
}

{
    section 'Résumé'
    printf 'Date: %s\n' "$(now)"
    printf 'RETRO_ROOT: %s\n' "$RETRO_ROOT"
    printf 'INSTALL_DIR: %s\n' "$INSTALL_DIR"
    printf 'Profil actif: %s\n' "$(active_profile)"
    printf 'Cible saves: %s\n' "$(saves_target)"

    section 'Système'
    uname -a 2>&1 || true
    if [[ -f /etc/batocera-release ]]; then cat /etc/batocera-release; fi
    if [[ -r /proc/device-tree/model ]]; then
        printf 'Modèle: '
        tr -d '\0' < /proc/device-tree/model
        printf '\n'
    fi

    section 'Température et alimentation'
    if command -v vcgencmd >/dev/null 2>&1; then
        vcgencmd measure_temp 2>&1 || true
        vcgencmd get_throttled 2>&1 || true
        vcgencmd measure_volts core 2>&1 || true
    else
        printf 'vcgencmd indisponible\n'
    fi
    for z in /sys/class/thermal/thermal_zone*/temp; do
        [[ -r "$z" ]] || continue
        raw="$(cat "$z")"
        awk -v v="$raw" 'BEGIN { printf "%s: %.1f C\n", ARGV[1], v/1000 }' "$z"
    done

    section 'Mémoire et stockage'
    run_if free -h
    run_if df -h "$RETRO_ROOT"
    run_if lsblk -o NAME,SIZE,FSTYPE,MOUNTPOINTS,MODEL

    section 'Profils'
    "$INSTALL_DIR/bin/list-profiles.sh" 2>&1 || true

    section 'USB'
    run_if lsusb

    section 'Périphériques d’entrée'
    if [[ -r /proc/bus/input/devices ]]; then
        grep -E '^(N:|H:)' /proc/bus/input/devices || true
    fi

    section 'Bluetooth'
    if command -v bluetoothctl >/dev/null 2>&1; then
        bluetoothctl list 2>&1 || true
        bluetoothctl devices 2>&1 || true
        bluetoothctl paired-devices 2>&1 || true
    else
        printf 'bluetoothctl indisponible\n'
    fi

    section 'Écrans DRM'
    for status in /sys/class/drm/card*-*/status; do
        [[ -r "$status" ]] || continue
        printf '%s: %s\n' "$status" "$(cat "$status")"
    done
    if command -v batocera-resolution >/dev/null 2>&1; then
        batocera-resolution listOutputs 2>&1 || true
        batocera-resolution currentMode 2>&1 || true
    fi

    section 'Réseau'
    run_if ip -brief address

    section 'Vérification du package'
    "$INSTALL_DIR/bin/verify-install.sh" 2>&1 || true
} | tee "$OUT"

printf '\nDiagnostic enregistré: %s\n' "$OUT"
if [[ "$PAUSE" -eq 1 && "${RETRO_TEST_MODE:-0}" != '1' ]]; then
    printf 'Appuie sur Entrée pour revenir au menu.\n'
    read -r _ || true
fi
