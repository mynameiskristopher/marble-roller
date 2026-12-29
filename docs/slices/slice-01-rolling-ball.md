# Slice 01: Arena & Rolling Ball

## Goal
Create the base 3D world with lighting, a flat floating arena, and a controllable rolling marble that responds to WASD/Arrow keys and respawns if it falls off.

## Deliverables
1. **Input Map (`project.godot`):** Ensure `move_forward`, `move_back`, `move_left`, `move_right`, `jump`, and `restart` actions exist.
2. **Player Scene (`scenes/player.tscn` + `scripts/player.gd`):**
   - `RigidBody3D` (radius `0.5`, mass `1.0`, linear_damp `0.4`, angular_damp `0.2`).
   - High-contrast colored `SphereMesh` so roll rotation is easy to see (or add a small equatorial stripe/dot child mesh).
   - Apply central force or torque in `_physics_process` based on input vector using `@export var move_force: float = 22.0` and `@export var max_speed: float = 14.0`.
   - Jump only when touching the ground (use a downward `RayCast3D` or contact check) with `@export var jump_impulse: float = 6.5`.
   - Respawn at `Vector3(0, 2, 0)` and zero out linear/angular velocity if `global_position.y < -5.0`.
3. **Main Scene (`scenes/main.tscn`):**
   - `WorldEnvironment` with a basic sky/ambient light + one `DirectionalLight3D` with shadows enabled.
   - A `StaticBody3D` floating platform (`20 x 1 x 20`) positioned so its top surface is at `y = 0`.
   - Instance `Player` at `(0, 1.5, 0)`.
   - Place a temporary static `Camera3D` at `(0, 10, 14)` looking at `(0, 0, 0)` so the slice is immediately playable.

## Done When
- Pressing F5 runs without warnings or errors.
- The marble rolls smoothly in all 4 directions, jumps cleanly once per ground contact, and resets to the center when falling off the edge.