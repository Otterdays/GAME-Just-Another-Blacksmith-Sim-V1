# Black Simulator Remake Redux V1

A 3D blacksmith forge simulator prototype built with **Godot 4.3** (GL Compatibility).

Run a blacksmith forge: craft weapons and armor, manage ore and metal supplies, serve walk-in customers before their patience runs out, and grow your gold and reputation.

## Controls

- **W / A / S / D** — Move around the forge
- **E** — Interact (craft / shop station)

## Gameplay & Progression

- **Starting Resources:** 500 gold, 10 iron, 2 steel, `New Smith` rank
- **Reputation Tiers:**
  - `New Smith` (0+)
  - `Journeyman` (200+)
  - `Master Smith` (500+)
- **Customers:** Peasant (0+ rep), Warrior (50+ rep), Merchant (150+ rep), Noble (300+ rep) — walk in on a timer (`12s`, max `3` active), wait at the counter, and leave if ignored (`-5` reputation).

### Parts Catalog

| Part | Materials | Sell Price | Rep | Unlock Rep |
| --- | --- | --- | --- | --- |
| Dagger | 2 iron | 120g | 10 | 0 |
| Axe | 3 iron, 2 steel | 350g | 25 | 50 |
| Helm | 2 iron, 3 steel | 500g | 30 | 150 |
| Sword | 1 iron, 4 steel, 1 rare ore | 800g | 50 | 300 |

## Project Structure

```text
.
├── docs/
│   └── DESIGN.md               # Game design & roadmap
├── scenes/
│   ├── main.tscn               # Main world, lighting, HUD, player, spawner
│   ├── forge.tscn              # Forge mesh & fire particles
│   └── customer.tscn           # Walk-in customer character
├── scripts/
│   ├── shop.gd                 # Economy, catalog, materials, save/load, serving
│   ├── player.gd               # WASD movement & E-interact raycast
│   ├── customer.gd             # Counter pathing & patience timer
│   ├── customer_spawner.gd     # Rep-gated customer spawning
│   ├── crafting.gd             # Craft station glow pulse
│   ├── craft_menu.gd           # Overlay menu controller
│   └── save_manager.gd         # JSON persistence (user://black_forge_save.json)
└── project.godot
```

## Running the Project

1. Open **Godot 4.3+** and import `project.godot`.
2. Press **F5** (or run `scenes/main.tscn`).
