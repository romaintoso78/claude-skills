#!/usr/bin/env bash
# Installe skills + agents + commands de ce repo dans ~/.claude/
# Usage (depuis le repo cloné) : bash install.sh
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CLAUDE="$HOME/.claude"

# --- Skills (dossiers avec SKILL.md) ---
if [ -d "$ROOT/skills" ]; then
  mkdir -p "$CLAUDE/skills"
  echo "==> Skills"
  n=0
  for d in "$ROOT"/skills/*/; do
    name="$(basename "$d")"
    rm -rf "$CLAUDE/skills/$name"
    cp -R "$d" "$CLAUDE/skills/$name"
    echo "  [ok] skills/$name"; n=$((n+1))
  done
  echo "    -> $n skills"
fi

# --- Agents (.md) ---
if [ -d "$ROOT/agents" ]; then
  mkdir -p "$CLAUDE/agents"
  echo "==> Agents"
  n=0
  for f in "$ROOT"/agents/*.md; do
    cp "$f" "$CLAUDE/agents/$(basename "$f")"
    echo "  [ok] agents/$(basename "$f")"; n=$((n+1))
  done
  echo "    -> $n agents"
fi

# --- Commands (.md) ---
if [ -d "$ROOT/commands" ]; then
  mkdir -p "$CLAUDE/commands"
  echo "==> Commands"
  n=0
  for f in "$ROOT"/commands/*.md; do
    cp "$f" "$CLAUDE/commands/$(basename "$f")"
    echo "  [ok] commands/$(basename "$f")"; n=$((n+1))
  done
  echo "    -> $n commands"
fi

echo "==> Terminé. Redémarre Claude Code pour charger agents & commands."
