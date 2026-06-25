#!/usr/bin/env bash
# Installe les skills de ce repo dans ~/.claude/skills/
# Usage (depuis le repo cloné) : bash install.sh
set -euo pipefail

DEST="$HOME/.claude/skills"
SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")/skills" && pwd)"
mkdir -p "$DEST"

echo "==> Installation des skills depuis $SRC"
count=0
for d in "$SRC"/*/; do
  name="$(basename "$d")"
  rm -rf "$DEST/$name"          # remplace proprement si déjà présent
  cp -R "$d" "$DEST/$name"
  if [ -f "$DEST/$name/SKILL.md" ] && grep -q "^name:" "$DEST/$name/SKILL.md"; then
    echo "  [ok] $name"; count=$((count+1))
  else
    echo "  ⚠️  $name : SKILL.md douteux"
  fi
done
echo "==> Terminé : $count skills installés dans $DEST"
