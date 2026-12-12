extends Node3D
# Crafting station — forge, anvil, tools.
# Attach to CraftStation; finds its own glow mesh safely.

var progress: float = 0.0
var glow_mesh: MeshInstance3D = null

func _ready():
	print("Craft station ready — interact with E to craft.")
	glow_mesh = get_node_or_null("GlowMesh") as MeshInstance3D

func _process(delta):
	progress = min(progress + delta * 0.5, 10.0)
	if glow_mesh and glow_mesh.get_surface_override_material(0):
		var mat = glow_mesh.get_surface_override_material(0) as StandardMaterial3D
		if mat:
			mat.emission_energy_multiplier = 1.0 + progress * 0.5

func activity_pulse():
	progress = 0.0
