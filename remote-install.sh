#!/usr/bin/env bash
# Installe skills + agents + commands SANS cloner manuellement.
# Usage :
#   curl -fsSL https://raw.githubusercontent.com/romaintoso78/claude-skills/main/remote-install.sh | bash
set -euo pipefail

REPO="https://github.com/romaintoso78/claude-skills.git"
CLAUDE="$HOME/.claude"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

echo "==> Clonage de $REPO"
git clone --depth 1 "$REPO" "$TMP/repo"

# Skills
mkdir -p "$CLAUDE/skills"; n=0
for d in "$TMP/repo/skills"/*/; do
  name="$(basename "$d")"
  rm -rf "$CLAUDE/skills/$name"; cp -R "$d" "$CLAUDE/skills/$name"
  echo "  [ok] skills/$name"; n=$((n+1))
done
echo "    -> $n skills"

# Agents
if [ -d "$TMP/repo/agents" ]; then
  mkdir -p "$CLAUDE/agents"; n=0
  for f in "$TMP/repo/agents"/*.md; do cp "$f" "$CLAUDE/agents/$(basename "$f")"; n=$((n+1)); done
  echo "    -> $n agents"
fi

# Commands
if [ -d "$TMP/repo/commands" ]; then
  mkdir -p "$CLAUDE/commands"; n=0
  for f in "$TMP/repo/commands"/*.md; do cp "$f" "$CLAUDE/commands/$(basename "$f")"; n=$((n+1)); done
  echo "    -> $n commands"
fi

echo "==> Terminé. Redémarre Claude Code pour charger agents & commands."
