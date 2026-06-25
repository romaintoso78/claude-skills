#!/usr/bin/env bash
# Installe les skills SANS cloner manuellement.
# Usage :
#   curl -fsSL https://raw.githubusercontent.com/romaintoso78/claude-skills/main/remote-install.sh | bash
set -euo pipefail

REPO="https://github.com/romaintoso78/claude-skills.git"
DEST="$HOME/.claude/skills"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

echo "==> Clonage de $REPO"
git clone --depth 1 "$REPO" "$TMP/repo"

mkdir -p "$DEST"
count=0
for d in "$TMP/repo/skills"/*/; do
  name="$(basename "$d")"
  rm -rf "$DEST/$name"
  cp -R "$d" "$DEST/$name"
  echo "  [ok] $name"; count=$((count+1))
done
echo "==> Terminé : $count skills installés dans $DEST"
