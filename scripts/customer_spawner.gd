extends Node3D
# Customer spawner — variety of customer types walk in on a timer.

const CUSTOMER_TYPES = [
	{"name": "Peasant", "budget": 150, "patience": 45.0, "orders": ["dagger"]},
	{"name": "Warrior", "budget": 600, "patience": 30.0, "orders": ["dagger", "axe", "helm"]},
	{"name": "Merchant", "budget": 900, "patience": 25.0, "orders": ["axe", "helm", "sword"]},
	{"name": "Noble", "budget": 2000, "patience": 20.0, "orders": ["sword", "helm"]},
]

@export var spawn_interval: float = 12.0
@export var max_customers: int = 3

var timer: float = 0.0
var shop: Node = null

func _ready():
	shop = get_parent()
	print("Customer spawner ready.")

func _process(delta):
	timer += delta
	if timer >= spawn_interval:
		timer = 0.0
		try_spawn()

func try_spawn():
	if not shop:
		return
	if shop.customers.size() >= max_customers:
		return
	# Pick customer type weighted by shop reputation (richer clients unlock later)
	var rep = shop.reputation
	var pool = [CUSTOMER_TYPES[0]]
	if rep >= 50:
		pool.append(CUSTOMER_TYPES[1])
	if rep >= 150:
		pool.append(CUSTOMER_TYPES[2])
	if rep >= 300:
		pool.append(CUSTOMER_TYPES[3])
	var ctype = pool[randi() % pool.size()]
	var order = ctype.orders[randi() % ctype.orders.size()]
	shop.spawn_customer(ctype.name, order, ctype.patience, ctype.budget)
