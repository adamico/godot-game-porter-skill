# Godot Porting Architecture: ECS-Lite Patterns

When porting legacy games (often written in procedural C or object-heavy C++), the most effective Godot architecture is **ECS-Lite** (Entity-Component-System). This uses Node composition to build complex entities from simple, reusable behaviors.

## 1. Composition over Inheritance

Avoid deep inheritance hierarchies. Instead, build "Host Nodes" that gain functionality by having "Component Nodes" as children.

### Pattern: Host and Child Components
*   **Host Node**: `CharacterBody2D` (Player or Enemy).
    *   Holds the physical presence and high-level orchestration logic.
    *   References its components via `@onready` variables.
*   **Component Nodes**: `Node` or `Node2D` (Health, Movement, Weapon).
    *   Handle exactly one concern.
    *   Communicate with the host or other components via **signals**.

## 2. Component Communication (Upwards & Downwards)

*   **Downwards (Host → Component)**: The host calls methods on children.
    *   *Example*: `health_component.take_damage(amount)`
*   **Upwards (Component → Host)**: The component emits signals that the host (or other systems) listens to.
    *   *Example*: `health_component.died.connect(_on_entity_death)`
*   **Cross-Component**: Use the Host as a broker or use a shared state object.

## 3. Autoloads (The Global Brain)

Replace global C headers (`global.h`, `vars.h`) with specialized Autoload singletons.

*   **`GameState.gd`**: Tracks score, player progress, and global flags.
*   **`LevelManager.gd`**: Handles scene transitions and level resource loading.
*   **`AudioManager.gd`**: Centralizes sound effect and music playback.
*   **`EventBus.gd`**: A dedicated singleton for high-level signals (e.g., `enemy_killed`, `item_picked_up`) that unrelated systems need to hear.

## 4. State Machines for Complex Logic

Map legacy "status" enums or nested `switch` statements to a `StateMachineComponent`.

*   Each state is a child node of the `StateMachine`.
*   States handle their own `physics_process` and `input`.
*   Transitions are handled by calling `state_machine.transition_to("StateName")`.

## 5. Rendering vs Logic

Legacy code often mixes rendering and logic. In Godot:
*   Logic lives in components and host scripts.
*   Rendering is handled by `Sprite2D`, `AnimatedSprite2D`, and `TileMapLayer`.
*   Use an `AnimationComponent` to bridge the two (e.g., updating the `region_rect` of a sprite based on energy or direction).
