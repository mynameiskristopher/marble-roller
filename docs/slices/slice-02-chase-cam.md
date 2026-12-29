# Slice 02: Smooth Chase Camera & Camera-Relative Movement

## Goal
Replace the static camera with a smooth-following camera rig and make WASD movement feel relative to the camera's facing direction.

## Deliverables
1. **Camera Rig (`scenes/main.tscn` + `scripts/camera_rig.gd`):**
   - Create a `Node3D` rig holding a `Camera3D` offset at `@export var offset: Vector3 = Vector3(0.0, 6.0, 9.0)`.
   - Smoothly follow the `Player` position in `_physics_process` using `lerp` with `@export var follow_speed: float = 7.0`.
   - Always orient the camera to look at `player.global_position + Vector3(0, 0.5, 0)`.
   - Optional mouse orbit: allow rotating the rig horizontally with the mouse **only when holding the right mouse button** (or gentle Q/E yaw keys) so testing in the editor stays effortless.
2. **Camera-Relative Controls (`scripts/player.gd`):**
   - Project the active camera's forward (`-basis.z`) and right (`basis.x`) vectors onto the XZ plane (`y = 0`, normalized) before applying movement force.
3. **Simple Obstacles (`scenes/main.tscn`):**
   - Add 2 ramps and 2 elevated mini-platforms (`StaticBody3D`) so camera elevation and movement feel are actually testable.

## Done When
- The camera glides smoothly behind the marble without jitter or flipping.
- "Forward" always pushes the marble away from the camera, even after rotating the camera view.