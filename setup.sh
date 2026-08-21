#!/usr/bin/env bash
set -euo pipefail

# zao-claude-kit setup
# Usage: ./setup.sh [TARGET_REPO]
# Copies .claude/, tools/, and patterns/ into TARGET_REPO (default: current directory)
# Idempotent: never deletes, only adds or leaves existing files untouched.

TARGET="${1:-.}"

if [ ! -d "$TARGET" ]; then
  echo "Error: TARGET_REPO '$TARGET' is not a directory" >&2
  exit 1
fi

if [ ! -d "$TARGET/.git" ]; then
  echo "Error: '$TARGET' does not appear to be a git repo (no .git/)" >&2
  exit 1
fi

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "=== zao-claude-kit setup ==="
echo ""

# Copy .claude/rules/ (never overwrite user's rules)
if [ ! -d "$TARGET/.claude" ]; then
  mkdir -p "$TARGET/.claude"
  echo "[CREATED] .claude/"
fi

if [ ! -d "$TARGET/.claude/rules" ]; then
  cp -r "$SCRIPT_DIR/.claude/rules" "$TARGET/.claude/"
  echo "[COPIED] .claude/rules/"
else
  echo "[EXISTS] .claude/rules/ (skipping - user may have customized)"
fi

# Copy settings.template.json
cp "$SCRIPT_DIR/.claude/settings.template.json" "$TARGET/.claude/"
echo "[COPIED] .claude/settings.template.json"

# Copy settings.json ONLY if it does not exist
if [ ! -f "$TARGET/.claude/settings.json" ]; then
  cp "$SCRIPT_DIR/.claude/settings.template.json" "$TARGET/.claude/settings.json"
  echo "[CREATED] .claude/settings.json (from template - edit with your stack)"
else
  echo "[EXISTS] .claude/settings.json (skipping - user has customized)"
fi

# Copy tools/
if [ ! -d "$TARGET/tools" ]; then
  cp -r "$SCRIPT_DIR/tools" "$TARGET/"
  echo "[COPIED] tools/"
else
  # Copy only if files do not exist (never overwrite)
  cp "$SCRIPT_DIR/tools/verify.py" "$TARGET/tools/" 2>/dev/null || echo "[EXISTS] tools/verify.py (skipping)"
  cp "$SCRIPT_DIR/tools/secret-guard.sh" "$TARGET/tools/" 2>/dev/null || echo "[EXISTS] tools/secret-guard.sh (skipping)"
fi

# Make tools executable
chmod +x "$TARGET/tools/verify.py" "$TARGET/tools/secret-guard.sh"
echo "[CHMOD +x] tools/ scripts"

# Copy patterns/
if [ ! -d "$TARGET/patterns" ]; then
  cp -r "$SCRIPT_DIR/patterns" "$TARGET/"
  echo "[COPIED] patterns/"
else
  echo "[EXISTS] patterns/ (skipping - user may have customized)"
fi

echo ""
echo "=== Setup complete ==="
echo ""
echo "Next steps:"
echo "  1. Review .claude/settings.json - extend allow list for your stack"
echo "  2. Delete any rule in .claude/rules/ you disagree with"
echo "  3. Read patterns/ - they are short"
echo "  4. Run: python3 tools/verify.py env"
echo "  5. Open: claude"
echo ""
