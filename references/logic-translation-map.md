# Logic Translation Map: C/C++ to GDScript

Use this reference to map common legacy procedural patterns to idiomatic Godot 4.6 GDScript.

## 1. Type Mapping

| Legacy C/C++ | GDScript 4.6 Equivalent | Notes |
|---|---|---|
| `int`, `long` | `int` | 64-bit by default. |
| `float`, `double` | `float` | 64-bit by default. |
| `char*`, `std::string` | `String` | |
| `bool` | `bool` | |
| `struct { ... }` | `class` or `Dictionary` | Use `class_name` for strong typing. |
| `enum { ... }` | `enum { ... }` | Enums are scoped to the class. |
| `void*` | `Variant` | |

## 2. Array & Data Management

| Legacy Pattern | GDScript Pattern |
|---|---|
| `int map[X][Y]` | `PackedInt32Array` (1D row-major) | Use `y * width + x` indexing. |
| `std::vector<T>` | `Array[T]` | Use typed arrays for performance and safety. |
| `linked list` | `Array` | Or use Node child structure if appropriate. |
| `NULL` / `nullptr` | `null` | |

## 3. Core Loop vs. Physics Frame

Legacy games often use a manual `while(running)` loop with `Sleep()`. Godot uses a fixed timestep.

*   **Logic (Movement, Physics)**: Use `_physics_process(delta)`.
    *   Scale movement by `delta` to ensure frame-rate independence.
*   **Visuals (Animations, Input)**: Use `_process(delta)`.
*   **Input Polling**: Use Godot's `InputMap` actions (`Input.is_action_pressed("fire")`).

## 4. Common Code Conversions

### Manual Speed Adjustment
**Legacy**:
```c
Me.pos.x += Me.speed.x * time_step;
```
**Godot**:
```gdscript
# In MovementComponent.gd
velocity += direction * acceleration * delta
# In DroidEntity.gd
move_and_slide()
```

### Randomness
**Legacy**: `rand() % 100`
**Godot**: `randi() % 100` or `randf_range(0.0, 1.0)`

### Function Calls
**Legacy**: `ProcessEnemys(AllEnemys)`
**Godot**: `get_tree().call_group("enemy", "process_ai")` (Decoupled messaging)

## 5. Memory Management
*   Legacy: `malloc` / `free` or `new` / `delete`.
*   Godot: `Node.instantiate()` / `queue_free()`.
*   **Important**: `RefCounted` objects (like `Resource`) are freed automatically when no references remain.
