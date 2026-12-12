# Godot external-folder enhancement workflow

When user references `E:\...` (outside workspace): use absolute native paths (`E:/...`) for `write_file`/`read_file` — MSYS bash handles `E:` natively; workspace guard only affects relative paths.

Steps (enhance existing Godot 3D prototype):
1. Load `godot-game-dev` skill; read `project.godot` + `scenes/main.tscn` + `docs/DESIGN.md`.
2. Confirm unfinished items (interact, buy UI, save/load, audio, particles) — ask brief clarification if user says vague "enhance".
3. Visual: edit `.tscn` emission/material + particles; boost light + blend_splits in main scene.
4. Interact: add `PhysicsRayQueryParameters3D` in `player.gd` for E; add `interact_at_station()` to `shop.gd`.
5. Save/load: new `scripts/save_manager.gd` (JSON → `user://`) + preload hook in `shop.gd` + `load_shop()` in `_ready()`.
6. Confirm brief reply format; no replay of already-shown steps; report: changed/verified/left.

Pitfalls:
- GDScript preload `.new()` works only inside engine — headless `-s` bypasses; validate with `--quit-after 60`.
- `.tscn` sub_resources must precede nodes that reference them; `load_steps` must match.
- `assets/` folders may be empty; add assets explicitly if user expects sound/particles to show.
