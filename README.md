# Godot Game Porter Skill

An expert agent skill for porting legacy game codebases (C, C++, SDL, etc.) to Godot 4.6+.

## Features

- **Architectural Mapping**: Automatically map legacy files to Godot equivalents.
- **Data Migration**: Strategies for converting ASCII/binary data to `.tres` resources.
- **Component Design**: ECS-lite breakdown for legacy entities.
- **GDScript Translation**: Idiomatic code translation from procedural C.
- **Validation**: Testing patterns using GUT.

## Installation

### Automatic
Run the installer script:
```bash
chmod +x install.sh
./install.sh
```

### Manual
Copy this directory to your platform's skill path:
- **Claude Code**: `~/.claude/skills/`
- **Gemini CLI**: `~/.gemini/skills/`
- **Cursor**: `.cursor/rules/`
- **Universal**: `~/.agents/skills/`

## Usage

In your IDE chat, type `/godot-game-porter` followed by your request:

- `/godot-game-porter map-architecture`
- `/godot-game-porter component-breakdown for enemy.c`
- `/godot-game-porter translate-logic for this move loop`

## Porting Reference

See the `references/` directory for deep-dives into:
- `architecture-patterns.md`
- `migration-guide.md`
- `logic-translation-map.md`
