#!/usr/bin/env bash
# Copie la version web de Prism Smash (dépôt Laurent-67370/crystal-hammer) dans www/,
# puis la synchronise dans le projet iOS. Usage : bash scripts/sync-web.sh [branche|tag|commit]
set -euo pipefail
REF="${1:-main}"
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
git clone --quiet --depth 1 --branch "$REF" https://github.com/Laurent-67370/crystal-hammer "$TMP/web" 2>/dev/null \
  || { git clone --quiet https://github.com/Laurent-67370/crystal-hammer "$TMP/web"; git -C "$TMP/web" checkout --quiet "$REF"; }
rm -rf "$ROOT/www"; mkdir -p "$ROOT/www"
cp "$TMP/web/index.html" "$ROOT/www/"
cp -r "$TMP/web/icons" "$ROOT/www/"
VERSION="$(grep -o "const VERSION = '[0-9.]*'" "$ROOT/www/index.html" | grep -o "[0-9.]*[0-9]")"
echo "Version web copiée : $VERSION ($(git -C "$TMP/web" rev-parse --short HEAD))"
sed -i.bak "s/MARKETING_VERSION = [0-9.]*;/MARKETING_VERSION = $VERSION;/" "$ROOT/ios/App/App.xcodeproj/project.pbxproj"
rm -f "$ROOT/ios/App/App.xcodeproj/project.pbxproj.bak"
cd "$ROOT" && npx cap sync ios
