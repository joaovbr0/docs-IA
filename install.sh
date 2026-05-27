#!/usr/bin/env bash
set -e

REPO_DIR="$(cd "$(dirname "$0")" && pwd)"
AGENTS_DEST="$HOME/.claude/agents"
COMMANDS_DEST="$HOME/.claude/commands"
DOCS_DEST="$HOME/.claude/docs"

echo "=== Claude Agents — Install ==="
echo "Agents   → $AGENTS_DEST"
echo "Commands → $COMMANDS_DEST"
echo "Docs     → $DOCS_DEST"
echo ""

mkdir -p "$AGENTS_DEST"
mkdir -p "$COMMANDS_DEST"
mkdir -p "$DOCS_DEST"

echo "▶ Installing agents..."
cp -r "$REPO_DIR/agents/." "$AGENTS_DEST/"
echo "  ✓ $(ls "$REPO_DIR/agents/" | wc -l | tr -d ' ') agents installed"

echo ""
echo "▶ Installing slash commands..."
cp -r "$REPO_DIR/commands/." "$COMMANDS_DEST/"
echo "  ✓ $(ls "$REPO_DIR/commands/" | wc -l | tr -d ' ') commands installed"

echo ""
echo "▶ Installing docs..."
cp -r "$REPO_DIR/docs/." "$DOCS_DEST/"
for d in "$REPO_DIR/docs"/*/; do
  name="$(basename "$d")"
  count="$(find "$DOCS_DEST/$name" -name '*.md' 2>/dev/null | wc -l | tr -d ' ')"
  echo "  ✓ $name ($count files)"
done

echo ""
echo "Done. Agents and slash commands are ready in Claude Code."
echo ""
echo "Slash commands available:"
echo "  /axios    — Axios HTTP client"
echo "  /nextjs14 — Next.js 14 + NextAuth v4"
echo "  /nextjs16 — Next.js 16 + Auth.js v5"
echo "  /nextauth — NextAuth.js v4"
echo "  /authjs   — Auth.js v5 (next-auth@5.x)"
echo "  /intl     — next-intl i18n"
