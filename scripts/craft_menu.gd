extends CanvasLayer
# Craft + Shop UI overlay triggered by interact (E).
@onready var shop: Node = get_tree().get_nodes_in_group("shop").front() if get_tree().get_nodes_in_group("shop").size()>0 else null

func _ready():
	visible = false

func _process(_delta):
	if Input.is_action_just_pressed("interact") and visible:
		# Toggle off with E when open
		visible = false
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func open(shop_ref, mode: String):
	shop = shop_ref
	visible = true
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	update_text(mode)

func update_text(mode: String):
	# Minimal UI text — full panel would expand; this keeps it light.
	if not $Panel/Title:
		return
	$Panel/Title.text = "Forge Menu — %s" % mode
	if mode == "craft" and shop:
		$Panel/Body.text = "Craft parts: dagger/axe/helm/sword\nUse E at CraftStation / Counter"
	elif mode == "shop" and shop:
		$Panel/Body.text = "Buy iron/steel/rare ore with gold."
