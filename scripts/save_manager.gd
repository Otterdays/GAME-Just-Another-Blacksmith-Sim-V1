extends Node
# Save/load manager — persists gold, rep, rank, materials, unlocks.
const SAVE_PATH := "user://black_forge_save.json"

func save_shop(shop) -> bool:
	var data = {
		"gold": shop.gold,
		"reputation": shop.reputation,
		"reputation_rank": shop.reputation_rank,
		"materials": shop.materials,
	}
	var f = FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	if f:
		f.store_string(JSON.stringify(data))
		f.close()
		print("Game saved.")
		return true
	print("Save failed.")
	return false

func load_shop(shop) -> bool:
	if not FileAccess.file_exists(SAVE_PATH):
		return false
	var f = FileAccess.open(SAVE_PATH, FileAccess.READ)
	if not f:
		return false
	var txt = f.get_as_text()
	f.close()
	var data = JSON.parse_string(txt)
	if data == null:
		return false
	shop.gold = int(data.get("gold", 500))
	shop.reputation = int(data.get("reputation", 0))
	shop.reputation_rank = str(data.get("reputation_rank", "New Smith"))
	shop.materials = data.get("materials", {"iron":10,"steel":2,"rare_ore":0})
	shop.update_rank()
	shop.update_hud()
	print("Game loaded. Gold=%d Rep=%d" % [shop.gold, shop.reputation])
	return true
