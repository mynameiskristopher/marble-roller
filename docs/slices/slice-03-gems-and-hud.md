# Slice 03: Collectible Gems, Timer & Minimal HUD

## Goal
Add the core game loop: 10 spinning glowing gems scattered across the arena, a 90-second countdown timer, and a minimal on-screen HUD.

## Deliverables
1. **Gem Scene (`scenes/gem.tscn` + `scripts/gem.gd`):**
   - `Area3D` with a `SphereShape3D` (radius `0.55`).
   - Visual: rotated `BoxMesh` (diamond shape) with a bright emissive `StandardMaterial3D` (`emission_enabled = true`).
   - Idle animation in `_process`: gently spin on Y axis and bob up/down using a sine wave.
   - Emit a custom signal `collected` when a node in group `"player"` enters, then `queue_free()`.
2. **HUD (`scenes/hud.tscn` + `scripts/hud.gd`):**
   - `CanvasLayer` with:
     - Top-left `Label`: `Gems: X / 10`
     - Top-right `Label`: `Time: 90.0`
     - Centered overlay panel (hidden during play) showing Win/Lose message and `[R] Restart`.
3. **Game Manager (`scripts/main.gd`):**
   - Put `Player` in group `"player"`.
   - Place 10 `Gem` instances across the main platform, ramps, and elevated blocks.
   - Track `gems_collected: int`, `time_left: float = 90.0`, and `game_active: bool`.
   - Trigger Win when all 10 gems are collected; trigger Lose when `time_left <= 0.0`.
   - Pressing `restart` (`R`) calls `get_tree().reload_current_scene()`.

## Done When
- All 10 gems spin, disappear on contact, and increment the counter.
- Timer counts down accurately, stops on win/lose, and `R` cleanly resets the entire run.