# Project: Marble Roller (Godot 4.x)

## Stack & Engine Rules
- **Engine:** Godot 4.x (Forward+ or Compatibility renderer).
- **Language:** GDScript with **strict static typing** on every variable, parameter, and return type (e.g., `var speed: float = 12.0`, `func _physics_process(delta: float) -> void:`).
- **Assets:** Primitive meshes only (`BoxMesh`, `SphereMesh`, `CylinderMesh`, `PrismMesh`) with `StandardMaterial3D` flat colors. Do NOT reference external `.glb`, `.obj`, `.png`, or audio files.

## Project Structure
- `scenes/` — `.tscn` scene files (`main.tscn`, `player.tscn`, `gem.tscn`, `hud.tscn`).
- `scripts/` — `.gd` scripts matching their scene names.
- `docs/slices/` — Sequential implementation plans. Execute only the requested slice.

## Scene & Physics Conventions
- **Player:** `RigidBody3D` named `Player` with a `SphereShape3D` collision shape and `SphereMesh` visual.
- **Ground & Platforms:** `StaticBody3D` with `BoxShape3D` and `BoxMesh`.
- **Collectibles:** `Area3D` nodes using `body_entered` signals (never `RigidBody3D` for pickups).
- **Input Actions:** Configure or verify `move_forward` (W/Up), `move_back` (S/Down), `move_left` (A/Left), `move_right` (D/Right), `jump` (Space), and `restart` (R) in `project.godot`.
- **Units:** 1 Godot unit = 1 meter. Y is up.

## Agent Guardrails
- Keep scripts small, readable, and single-purpose. Use `@export` for gameplay tuning values (speed, torque, jump impulse, camera offset, timer duration) so they can be adjusted in the Godot Inspector.
- Never rename existing node paths or signals without updating every `.tscn` and `.gd` reference.
- Do not modify files outside the scope of the active slice.
- After completing a slice, list the files created/modified and give a 2-sentence manual playtest checklist.