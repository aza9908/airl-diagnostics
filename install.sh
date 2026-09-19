#!/bin/bash
# Установка навыка airl-diagnostics. Запуск: bash install.sh
set -e

SRC="$(cd "$(dirname "$0")" && pwd)"
DEST="$HOME/.claude/skills/airl-diagnostics"

mkdir -p "$DEST/references"
cp "$SRC/SKILL.md" "$DEST/SKILL.md"
cp "$SRC/references/"*.md "$DEST/references/"

echo ""
echo "Готово. Установлен навык: airl-diagnostics"
echo "Папка: $DEST"
echo ""
echo "Осталось два шага:"
echo "  1. В VS Code нажмите Cmd+Shift+P, выберите Developer: Reload Window"
echo "  2. В панели Claude наберите /airl-diagnostics"
echo ""
