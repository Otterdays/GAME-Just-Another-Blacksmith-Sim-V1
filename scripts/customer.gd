extends CharacterBody3D
# Customer — walks from spawn to counter, waits, pays or storms out.

var customer_type: String = "Peasant"
var order_part: String = "dagger"
var patience: float = 30.0
var budget: int = 150

var wait_time: float = 0.0
var target_pos: Vector3 = Vector3(0, 0, 4)
var shop: Node = null
var served: bool = false

func setup(ctype: String, order: String, pat: float, bud: int, shop_ref: Node):
	customer_type = ctype
	order_part = order
	patience = pat
	budget = bud
	shop = shop_ref

func _process(delta):
	wait_time += delta
	# Walk toward counter
	var to_target = target_pos - position
	to_target.y = 0
	if to_target.length() > 0.2:
		var dir = to_target.normalized()
		velocity.x = dir.x * 2.0
		velocity.z = dir.z * 2.0
	else:
		velocity.x = 0
		velocity.z = 0
	velocity.y = -9.8
	move_and_slide()
	# Patience timeout
	if wait_time > patience and not served:
		leave_angry()

func leave_angry():
	if shop and shop.has_method("customer_left"):
		shop.customer_left(self)
	queue_free()
