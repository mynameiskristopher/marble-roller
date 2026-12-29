# Slice 04: Visual Polish, Hazards & Game Feel

## Goal
Add lightweight "game feel" and replayability using only built-in Godot primitives and particles—no external assets required.

## Deliverables
1. **Pickup Pop Effect (`scenes/gem.tscn` or `scripts/gem.gd`):**
   - Spawn a short one-shot `GPUParticles3D` burst (6–10 tiny bright cubes) at the gem's position when collected, freeing itself automatically after `0.6` seconds.
2. **Moving Platform & Bounce Pad (`scenes/main.tscn` + small scripts):**
   - One `AnimatableBody3D` platform gliding smoothly back and forth between two `@export` Vector3 points using a `Tween` or sine phase.
   - One bright green `Area3D` jump pad that applies an upward impulse (`@export var boost_impulse: float = 13.0`) on contact.
3. **Best Time Display (`scripts/main.gd` + `scripts/hud.gd`):**
   - Save and load the fastest win time locally using `ConfigFile` at `user://save.cfg`.
   - Show `Best: --` or `Best: 24.3s` on the HUD and update it on a new record.
4. **Pause / Quick Reset Polish:**
   - Ensure `Player` velocity resets cleanly if the player presses `R` mid-air, and disable player input once the Win/Lose overlay is visible.

## Done When
- Collecting gems gives a crisp visual pop.
- The moving platform carries the marble reliably without clipping through it.
- Beating your previous run updates the saved best time across restarts.