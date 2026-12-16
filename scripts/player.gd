extends CharacterBody3D
# Player — third-person WASD movement + E interact.

@export var speed: float = 5.0
@export var interact_range: float = 3.5

func _physics_process(_delta):
	var input_dir = Vector2.ZERO
	input_dir.x = Input.get_action_strength("move_right") - Input.get_action_strength("move_left")
	input_dir.y = Input.get_action_strength("move_back") - Input.get_action_strength("move_forward")
	var dir = Vector3(input_dir.x, 0, input_dir.y)
	if dir.length() > 0.01:
		dir = dir.normalized()
		velocity.x = dir.x * speed
		velocity.z = dir.z * speed
		rotation.y = atan2(-dir.x, -dir.z)
	else:
		velocity.x = move_toward(velocity.x, 0, speed)
		velocity.z = move_toward(velocity.z, 0, speed)
	velocity.y = -9.8
	move_and_slide()

func _process(_delta):
	if Input.is_action_just_pressed("interact"):
		try_interact()

func try_interact():
	var space = get_world_3d().direct_space_state
	var query = PhysicsRayQueryParameters3D.create(global_position + Vector3(0,0.5,0), global_position + global_transform.basis.z * interact_range)
	query.collide_with_areas = false
	var result = space.intersect_ray(query)
	if result:
		var node = result["collider"]
		# Try to reach a station/shop node and trigger interaction
		while node:
			if node.has_method("interact_at_station"):
				node.interact_at_station()
				return
			node = node.get_parent()
		print("Nothing to interact with.")
