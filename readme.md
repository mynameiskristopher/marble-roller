# Marble Roller (Godot 4)

A lightweight 3D physics marble-roller game built in **Godot 4** using statically typed GDScript and primitive geometry. Roll across a floating arena, navigate ramps and moving platforms, collect all 10 glowing gems before the timer runs out, and chase a faster best time.

## Features
- **Physics-based rolling & jumping:** `RigidBody3D` marble with ground-checked jumping and automatic respawn if you fall off the edge.
- **Smooth chase camera:** Follows the marble with camera-relative movement and optional yaw rotation.
- **Core game loop:** 10 spinning, emissive collectible gems with particle pop bursts, a 90-second countdown timer, and instant restart.
- **Arena obstacles:** Ramps, elevated platforms, a moving `AnimatableBody3D` platform, and a bounce pad.
- **Persistent best time:** Saves your fastest win locally via `ConfigFile` (`user://save.cfg`).
- **Zero external assets:** Built entirely with Godot primitive meshes and `StandardMaterial3D` materials.

## Controls
| Action | Input |
| :--- | :--- |
| Roll / Move | `WASD` or `Arrow Keys` |
| Jump | `Space` |
| Rotate Camera (if enabled) | `Q` / `E` or Right Mouse Drag |
| Restart Run | `R` |

## Requirements
- [Godot 4.x](https://godotengine.org/download/)

## How to Run

### Play directly from the terminal
```bash
git clone git@github.com:mynameiskristopher/marble-roller.git
cd marble-roller
godot
```

### Open in the Godot Editor
```bash
godot -e --path /path/to/marble-roller
```
Press **`F5`** to run the game and **`F8`** to stop.

## Project Structure
- `scenes/` — Scene files (`main.tscn`, `player.tscn`, `gem.tscn`, `hud.tscn`).
- `scripts/` — Statically typed GDScript logic matching each scene.
- `docs/slices/` — Sequential implementation specs used to build the game in playable slices.
- `AGENTS.md` — Project conventions and guardrails for AI-assisted coding workflows.

## License
All rights reserved.