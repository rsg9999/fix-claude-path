#!/bin/sh
# fix-claude-path.sh — fixes "command not found: claude" on macOS

set -e

CLAUDE=$(find "$HOME/.local/bin" /usr/local/bin /opt/homebrew/bin -name claude -type f 2>/dev/null | head -1)

if [ -z "$CLAUDE" ]; then
  echo "Claude Code not installed. Install first: curl -fsSL https://claude.ai/install.sh | sh"
  exit 1
fi

RC="$HOME/.zshrc"
[ "$(basename "$SHELL")" = "bash" ] && RC="$HOME/.bashrc"

LINE="export PATH=\"$(dirname "$CLAUDE"):\$PATH\""
touch "$RC"
grep -qF "$LINE" "$RC" || echo "$LINE" >> "$RC"

echo "✓ Fixed. Run: source $RC"
