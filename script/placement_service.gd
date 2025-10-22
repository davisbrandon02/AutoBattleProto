class_name PlacementService
extends Node2D

# Places buildings on the map
@export var entities_node: Node2D
@export var placement_preview_node: Node2D
var is_placing: bool = false

# Assign this when spawning buildings
@export var path_placement_service: PathPlacementService

func start_placing(building_scene: PackedScene):
	var inst: Building = building_scene.instantiate()
	inst.position = get_global_mouse_position()
	placement_preview_node.add_child(inst)
	is_placing = true
	print("Placing %s, click pos to place." % building_scene.resource_name)

func cancel_placing():
	is_placing = false
	# Delete preview placement
	for child in placement_preview_node.get_children():
		child.queue_free()
	print("Placement canceled.")

func place(pos: Vector2):
	for building: Building in placement_preview_node.get_children():
		# Move to entities and start it
		building.reparent(entities_node)
		# Assign the path placement service so building can use it when clicked
		building.path_placement_service = path_placement_service
		building.start()
		print("Placed %s at %s." % [building.name, pos])

# Gets mouse input when expected
func _input(event: InputEvent) -> void:
	# Left click
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.is_pressed():
		if is_placing:
			place(get_global_mouse_position())
	elif event is InputEventMouseMotion:
		if is_placing:
			for child in placement_preview_node.get_children():
				child.position = get_global_mouse_position()
	elif Input.is_action_just_pressed("cancel_placement"):
		# Cancel placement
		if is_placing:
			cancel_placing()
