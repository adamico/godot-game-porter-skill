# Data Migration Guide: Legacy to .tres

Porting a game requires moving from custom runtime parsing (slow, error-prone) to static, pre-baked Godot `Resource` files.

## 1. Create the Data Schema

Define a GDScript extending `Resource` that mirrors the legacy data structure. Use `@export` so the data is visible in the Inspector.

```gdscript
# res://data/droid_data.gd
class_name DroidData
extends Resource

@export var name: String = ""
@export var max_speed: float = 0.0
@export var aggression: int = 0
```

## 2. Build the @tool Converter

Create an `EditorPlugin` or a simple script running in the editor to parse the legacy files and save them as `.tres`.

### Pattern: Legacy File Resolver
Use `ProjectSettings.globalize_path("res://")` to find files outside the Godot project folder (e.g., in the legacy `src/` or `map/` directories).

```gdscript
func _resolve_legacy_path(filename: String) -> String:
    var project_dir := ProjectSettings.globalize_path("res://")
    var parent_dir := project_dir.rstrip("/").get_base_dir()
    return parent_dir.path_join("legacy_data").path_join(filename)
```

### Pattern: Sequential Parsing
For ASCII map files or rulesets, read the file line-by-line or split into sections using delimiters.

```gdscript
func _parse_ruleset(text: String) -> void:
    var sections = text.split("*** Start of Section ***", false)
    for section in sections:
        # Extract values using regex or simple string find/substr
        var data = DroidData.new()
        data.name = _extract_string(section, "Name:")
        ResourceSaver.save(data, "res://data/converted/droid_" + data.name + ".tres")
```

## 3. Map Files → TileMapLayer

Legacy ASCII grids (like those in Freedroid) should be converted into `LevelData` resources first, then consumed by a generator tool.

1.  **LevelData Resource**: Stores a `PackedInt32Array` of tile IDs and an array of `WaypointData`.
2.  **Generator Tool**: Iterates through the `LevelData`, calls `tilemap.set_cell()`, and instances markers/entities at specific coordinates.

## 4. Automation & Idempotency

*   **Scan & Save**: Use `EditorInterface.get_resource_filesystem().scan()` after running your converter so the new files show up in the Editor immediately.
*   **Re-bake often**: Ensure your converter script clears previously generated entities/tiles before adding new ones to allow for easy updates when legacy data changes.
