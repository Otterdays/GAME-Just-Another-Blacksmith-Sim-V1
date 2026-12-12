# Black Simulator — Blacksmith Forge Game Design

## Concept
Run a blacksmith forge in 3D. Craft weapons/armor for walk-in customers,
manage materials, grow gold + reputation, unlock better parts and richer clients.

## Controls
- WASD — walk around the forge
- E — interact (craft / serve at counter)

## Progression System
- Start: 500 gold, 10 iron, 2 steel, "New Smith"
- Each craft consumes materials, grants reputation
- Tiers: New Smith (0) → Journeyman (200) → Master Smith (500)
- Part unlocks gated by reputation: dagger 0, axe 50, helm 150, sword 300

## Parts Catalog
| Part | Materials | Sell | Rep | Unlock |
| Dagger | 2 iron | 120g | 10 | 0 |
| Axe | 3 iron + 2 steel | 350g | 25 | 50 |
| Helm | 2 iron + 3 steel | 500g | 30 | 150 |
| Sword | 1 iron + 4 steel + 1 rare | 800g | 50 | 300 |

## Materials
- Buy iron / steel / rare ore with gold (shopkeeper UI — next)
- Future: mining mini-game for raw ore

## Customers
- Spawner drip-feeds walk-ins every ~12s, max 3 at once
- Types unlock with reputation:
  - Peasant (0+): orders dagger, budget 150, patient
  - Warrior (50+): dagger/axe/helm, budget 600
  - Merchant (150+): axe/helm/sword, budget 900, impatient
  - Noble (300+): sword/helm, budget 2000, very impatient
- Walk to counter, wait; storm out on timeout (−5 rep)

## Scenes / Scripts
- `scenes/main.tscn` — world root (shop.gd): ground, light, camera,
  forge instance, craft station, player, customer spawner, HUD
- `scenes/forge.tscn` — forge + anvil meshes
- `scenes/customer.tscn` — capsule customer body
- `scripts/shop.gd` — economy, catalog, materials, spawn/serve
- `scripts/customer.gd` — walk-to-counter AI, patience
- `scripts/customer_spawner.gd` — timed spawns, rep-gated pool
- `scripts/crafting.gd` — forge glow feedback
- `scripts/player.gd` — WASD third-person movement

## Next Steps
- E-to-interact: craft menu + serve-customer prompt at counter
- Buy-materials UI (shopkeeper)
- Forge visuals: fire particles, anvil, hammer, glow
- Audio: hammer hits, bellows, coin
- Day/night + save/load (rep, gold, unlocks)
