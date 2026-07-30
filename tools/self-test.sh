#!/usr/bin/env bash
set -Eeuo pipefail

SCRIPT_DIR="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
PACKAGE_ROOT="$(dirname "$SCRIPT_DIR")"
BATOCERA_DIR="$PACKAGE_ROOT/batocera"

printf '1/9 Validation syntaxique Bash...\n'
while IFS= read -r file; do
    bash -n "$file"
done < <(find "$PACKAGE_ROOT" -type f -name '*.sh' -print | sort)

TEMP_ROOT="$(mktemp -d)"
cleanup() { rm -rf "$TEMP_ROOT"; }
trap cleanup EXIT

export RETRO_ROOT="$TEMP_ROOT/userdata"
export RETRO_TEST_MODE=1
export RETRO_ALLOW_NON_ROOT=1
export INSTALL_DIR="$BATOCERA_DIR"
mkdir -p "$RETRO_ROOT/saves" "$RETRO_ROOT/system" "$RETRO_ROOT/roms/ports"
printf 'ancienne sauvegarde\n' > "$RETRO_ROOT/saves/existing.sav"
TEST_PROFILES="$TEMP_ROOT/profiles.txt"
printf 'alpha\nbeta\n' > "$TEST_PROFILES"

printf '2/9 Installation et migration...\n'
bash "$BATOCERA_DIR/install.sh" --profiles "$TEST_PROFILES"
[[ -L "$RETRO_ROOT/saves" ]]
[[ "$(cat "$RETRO_ROOT/profiles/.active")" == 'alpha' ]]
[[ -f "$RETRO_ROOT/profiles/alpha/saves/existing.sav" ]]

printf '3/9 Récupération après verrou obsolète...\n'
mkdir -p "$RETRO_ROOT/system/.diy-retro-pi-profile.lock"
printf '999999\n' > "$RETRO_ROOT/system/.diy-retro-pi-profile.lock/pid"

printf '4/9 Changement de profil...\n'
printf 'alpha\n' > "$RETRO_ROOT/saves/alpha.sav"
bash "$BATOCERA_DIR/bin/switch-profile.sh" beta --no-reboot
[[ "$(cat "$RETRO_ROOT/profiles/.active")" == 'beta' ]]
printf 'beta\n' > "$RETRO_ROOT/saves/beta.sav"
[[ -f "$RETRO_ROOT/profiles/beta/saves/beta.sav" ]]
[[ ! -f "$RETRO_ROOT/profiles/beta/saves/alpha.sav" ]]

printf '5/9 Sauvegarde et restauration...\n'
BACKUP_OUTPUT="$(bash "$BATOCERA_DIR/bin/backup-profiles.sh")"
ARCHIVE="$(printf '%s\n' "$BACKUP_OUTPUT" | tail -n 1)"
[[ -f "$ARCHIVE" ]]
rm -f "$RETRO_ROOT/profiles/beta/saves/beta.sav"
bash "$BATOCERA_DIR/bin/restore-profiles.sh" "$ARCHIVE"
[[ -f "$RETRO_ROOT/profiles/beta/saves/beta.sav" ]]

printf '6/9 Rejet d’une archive contenant un lien symbolique...\n'
BAD_TREE="$TEMP_ROOT/bad-archive"
mkdir -p "$BAD_TREE/profiles/evil/saves"
ln -s /tmp "$BAD_TREE/profiles/evil/saves/outside"
printf 'evil\n' > "$BAD_TREE/profiles/.active"
BAD_ARCHIVE="$TEMP_ROOT/bad-profiles.tar.gz"
tar -czf "$BAD_ARCHIVE" -C "$BAD_TREE" profiles
if bash "$BATOCERA_DIR/bin/restore-profiles.sh" "$BAD_ARCHIVE" >/dev/null 2>&1; then
    echo 'Une archive contenant un lien symbolique a été acceptée.' >&2
    exit 1
fi

printf '7/9 Import EasyRPG...\n'
GAME="$TEMP_ROOT/TestGame"
mkdir -p "$GAME"
printf 'db\n' > "$GAME/RPG_RT.ldb"
printf 'map\n' > "$GAME/RPG_RT.lmt"
bash "$BATOCERA_DIR/bin/rpgmaker-import.sh" "$GAME" 'Jeu Test'
[[ -d "$RETRO_ROOT/roms/easyrpg/Jeu Test.easyrpg" ]]

printf '8/9 Vérification...\n'
bash "$BATOCERA_DIR/bin/verify-install.sh"

printf '9/9 Désinstallation sans perte...\n'
bash "$BATOCERA_DIR/uninstall.sh"
[[ -d "$RETRO_ROOT/saves" && ! -L "$RETRO_ROOT/saves" ]]
[[ -f "$RETRO_ROOT/saves/beta.sav" ]]

printf '\nTous les tests ont réussi.\n'
