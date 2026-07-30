#!/usr/bin/env bash
set -Eeuo pipefail

[[ "$(id -u)" -eq 0 ]] || { echo 'Exécute ce script avec sudo.' >&2; exit 1; }
ARCH="$(uname -m)"
case "$ARCH" in
    aarch64|arm64) ;;
    *) echo "Ce script refuse un binaire non ARM64. Architecture: $ARCH" >&2; exit 1 ;;
esac

for cmd in curl python3; do
    command -v "$cmd" >/dev/null 2>&1 || { echo "$cmd est requis." >&2; exit 1; }
done

API='https://api.github.com/repos/melonDS-emu/melonDS/releases/latest'
JSON="$(mktemp)"
trap 'rm -f "$JSON"' EXIT
curl --fail --location --retry 3 --connect-timeout 15 -H 'Accept: application/vnd.github+json' "$API" -o "$JSON"

URL="$(python3 - "$JSON" <<'PY2'
import json, re, sys
with open(sys.argv[1], encoding='utf-8') as f:
    data = json.load(f)
assets = data.get('assets', [])
patterns = [
    re.compile(r'linux.*(?:arm64|aarch64).*\.appimage$', re.I),
    re.compile(r'(?:arm64|aarch64).*linux.*\.appimage$', re.I),
    re.compile(r'(?:arm64|aarch64).*\.appimage$', re.I),
]
for pattern in patterns:
    for asset in assets:
        name = asset.get('name', '')
        if pattern.search(name) and not re.search(r'x86|amd64', name, re.I):
            print(asset.get('browser_download_url', ''))
            raise SystemExit
PY2
)"

if [[ -z "$URL" ]]; then
    cat >&2 <<'EOF'
Aucun AppImage Linux ARM64 n'est présent dans la dernière release officielle.
Le script s'arrête volontairement au lieu de télécharger un binaire x86-64 ou un fork non vérifié.
Consulte : https://github.com/melonDS-emu/melonDS/releases
EOF
    exit 2
fi

DEST_DIR='/opt/melonds-arm64'
DEST="$DEST_DIR/melonDS.AppImage"
mkdir -p "$DEST_DIR"
TEMP="$DEST.download"
printf 'Téléchargement officiel: %s\n' "$URL"
curl --fail --location --retry 3 --connect-timeout 15 "$URL" -o "$TEMP"
chmod 0755 "$TEMP"
mv -f "$TEMP" "$DEST"
ln -sfn "$DEST" /usr/local/bin/melonds-arm64

printf 'melonDS ARM64 installé: %s\n' "$DEST"
printf 'Commande: melonds-arm64\n'
