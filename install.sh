#!/bin/bash
# godot-game-porter-skill Installer

SKILL_NAME="godot-game-porter-skill"
SOURCE_DIR=$(cd "$(dirname "$0")" && pwd)

echo "Installing $SKILL_NAME..."

# Detection logic
PLATFORMS=(
    "$HOME/.claude/skills"
    ".cursor/rules"
    "$HOME/.cursor/rules"
    ".github/skills"
    "$HOME/.codeium/windsurf/skills"
    ".windsurf/rules"
    ".clinerules"
    "$HOME/.gemini/skills"
    ".kiro/skills"
    ".trae/rules"
    ".roo/rules"
    "$HOME/.config/goose/skills"
    "$HOME/.agents/skills"
)

INSTALLED_COUNT=0

for path in "${PLATFORMS[@]}"; do
    if [ -d "$(dirname "$path")" ] || [ -f "$path" ]; then
        target_path="$path/$SKILL_NAME"
        if [[ "$path" == ".clinerules" ]]; then
            target_path=".clinerules"
            cat "$SOURCE_DIR/SKILL.md" >> "$target_path"
        else
            mkdir -p "$path"
            cp -R "$SOURCE_DIR" "$target_path"
        fi
        echo "  [+] Installed to: $path"
        ((INSTALLED_COUNT++))
    fi
done

if [ $INSTALLED_COUNT -eq 0 ]; then
    echo "  [!] No platforms detected. Please copy the directory manually."
else
    echo "Successfully installed to $INSTALLED_COUNT platforms."
fi
