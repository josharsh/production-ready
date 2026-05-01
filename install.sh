#!/usr/bin/env bash
set -euo pipefail

SKILL_DIR="$HOME/.claude/skills/production-ready"
SOURCE_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "Installing Production Ready skill..."

# Create directory
mkdir -p "$SKILL_DIR"

# Copy skill file
cp "$SOURCE_DIR/skills/production-ready/SKILL.md" "$SKILL_DIR/SKILL.md"

echo ""
echo "Installed successfully!"
echo ""
echo "Usage:"
echo "  /production-ready             — calibrate and enforce your standards"
echo "  /production-ready check       — review code against standards"
echo "  /production-ready standards   — show current standards"
echo ""
echo "Skill is installed at: $SKILL_DIR/SKILL.md"
