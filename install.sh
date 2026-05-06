#!/bin/bash
# Emma installer — copies the skill + slash commands to ~/.claude/

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

SKILLS_DIR="$HOME/.claude/skills"
COMMANDS_DIR="$HOME/.claude/commands"

echo ""
echo "📦 מתקין את אמה..."
echo ""

# Make sure target dirs exist
mkdir -p "$SKILLS_DIR/emma"
mkdir -p "$COMMANDS_DIR"

# Copy the skill files (SKILL.md + teacher.md)
cp "$SCRIPT_DIR/SKILL.md" "$SKILLS_DIR/emma/SKILL.md"
cp "$SCRIPT_DIR/teacher.md" "$SKILLS_DIR/emma/teacher.md"
echo "✅ סקיל הותקן: $SKILLS_DIR/emma/"

# Copy the slash commands
for cmd in emma vocab expr note roleplay; do
  cp "$SCRIPT_DIR/$cmd.md" "$COMMANDS_DIR/$cmd.md"
done
echo "✅ פקודות הותקנו: $COMMANDS_DIR/ (emma, vocab, expr, note, roleplay)"

echo ""
echo "🎉 הכל מוכן."
echo ""
echo "כדי להתחיל: פתח Claude Code ותכתוב — היי אמה"
echo ""
echo "אמה תשאל אותך 5 שאלות קצרות בעברית בפעם הראשונה (שם, רמה, מטרה),"
echo "תיצור לך תיקיית ~/emma/ עם הבנקים האישיים שלך, ואז עוברים לאנגלית."
echo ""
