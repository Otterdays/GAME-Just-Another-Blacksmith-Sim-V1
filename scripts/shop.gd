extends Node3D
# Black Simulator — Blacksmith Shop Manager.
# Owns gold, materials, reputation, part catalog, customer list.

@export var gold: int = 500
@export var reputation: int = 0
@export var reputation_rank: String = "New Smith"

var save_mgr = preload("res://scripts/save_manager.gd").new()

var materials: Dictionary = {"iron": 10, "steel": 2, "rare_ore": 0}

var part_catalog: Dictionary = {
	"dagger": {"iron": 2, "steel": 0, "rare_ore": 0, "sell": 120, "time": 5.0, "rep": 10, "unlock": 0},
	"axe": {"iron": 3, "steel": 2, "rare_ore": 0, "sell": 350, "time": 15.0, "rep": 25, "unlock": 50},
	"helm": {"iron": 2, "steel": 3, "rare_ore": 0, "sell": 500, "time": 20.0, "rep": 30, "unlock": 150},
	"sword": {"iron": 1, "steel": 4, "rare_ore": 1, "sell": 800, "time": 30.0, "rep": 50, "unlock": 300},
}

var customers: Array = []

@onready var hud_money: Label = $UI/HUD/Money
@onready var hud_rep: Label = $UI/HUD/Reputation
@onready var craft_station: Node3D = $CraftStation

func _ready():
	print("Black Forge initialized. Gold=%d Rank=%s" % [gold, reputation_rank])
	update_hud()
	save_mgr.load_shop(self)

func is_unlocked(part_name: String) -> bool:
	return reputation >= int(part_catalog[part_name].unlock)

func has_materials(part_name: String) -> bool:
	var p = part_catalog[part_name]
	for mat in ["iron", "steel", "rare_ore"]:
		if materials.get(mat, 0) < int(p[mat]):
			return false
	return true

func craft_part(part_name: String) -> bool:
	if not part_catalog.has(part_name):
		print("Unknown part: %s" % part_name)
		return false
	if not is_unlocked(part_name):
		print("%s locked — need %d rep." % [part_name, part_catalog[part_name].unlock])
		return false
	if not has_materials(part_name):
		print("Missing materials for %s." % part_name)
		return false
	var p = part_catalog[part_name]
	for mat in ["iron", "steel", "rare_ore"]:
		materials[mat] -= int(p[mat])
	reputation += int(p.rep)
	update_rank()
	if craft_station and craft_station.has_method("activity_pulse"):
		craft_station.activity_pulse()
	print("Crafted %s! Rep=%d" % [part_name, reputation])
	update_hud()
	return true

func buy_material(mat: String, amount: int, unit_price: int) -> bool:
	var total = amount * unit_price
	if gold < total:
		print("Not enough gold for %dx %s." % [amount, mat])
		return false
	gold -= total
	materials[mat] = materials.get(mat, 0) + amount
	print("Bought %dx %s. Gold=%d" % [amount, mat, gold])
	update_hud()
	return true

func spawn_customer(ctype: String, order: String, patience: float, budget: int):
	var scene = load("res://scenes/customer.tscn") as PackedScene
	var c = scene.instantiate()
	c.position = $CustomerSpawn.position
	c.setup(ctype, order, patience, budget, self)
	add_child(c)
	customers.append(c)
	print("%s walked in — wants %s (budget %d)." % [ctype, order, budget])

func serve_customer(customer) -> bool:
	if not craft_part(customer.order_part):
		return false
	var p = part_catalog[customer.order_part]
	var price = mini(int(p.sell * 1.2), customer.budget)
	gold += price
	customers.erase(customer)
	customer.queue_free()
	print("Sold %s for %d gold! Total=%d" % [customer.order_part, price, gold])
	update_hud()
	return true

func customer_left(customer):
	customers.erase(customer)
	reputation = maxi(reputation - 5, 0)
	update_rank()
	update_hud()
	print("Customer stormed out. Rep=%d" % reputation)

func update_rank():
	if reputation >= 500:
		reputation_rank = "Master Smith"
	elif reputation >= 200:
		reputation_rank = "Journeyman"
	else:
		reputation_rank = "New Smith"

func update_hud():
	if hud_money:
		hud_money.text = "Gold: %d   Iron: %d   Steel: %d   Rare: %d" % [gold, materials.iron, materials.steel, materials.rare_ore]
	if hud_rep:
		hud_rep.text = "Reputation: %s (%d)" % [reputation_rank, reputation]

func save_game():
	if save_mgr:
		save_mgr.save_shop(self)

func load_game():
	if save_mgr:
		save_mgr.load_shop(self)

func interact_at_station():
	print("Interacted at station. Open craft/shop menu.")
