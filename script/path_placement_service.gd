class_name PathPlacementService
extends Node2D

# Is called by units to set path placement points and to call the UI.
var is_placing: bool = false
var placing_for_building: Building = null
var current_path: Array[Vector2]

@export var path_placement_line: Line2D
@export var ui_manager: UIManager


func add_to_path(pos: Vector2):
	current_path.append(pos)
	path_placement_line.add_point(pos)
	print("Added point %s to path for %s." % [pos, placing_for_building.name])
	ui_manager.update_destination_confirmation(true, current_path.size())

func finish_placing_path():
	path_placement_line.clear_points()
	if current_path.size() > 0:
		placing_for_building.destination_queue = current_path
		print("Set destination queue for %s, length %." % [placing_for_building.name, current_path.size()])
	else:
		cancel_placing()
	path_placement_line.clear_points()
	ui_manager.update_destination_confirmation(false, 0)

func start_placing(building: Building):
	is_placing = true
	placing_for_building = building
	if building.destination_queue.size() > 0:
		path_placement_line.clear_points()
		path_placement_line.add_point(building.position)
		for point in building.destination_queue:
			path_placement_line.add_point(point)
	else:
		path_placement_line.add_point(building.position)
	# Show the UI Destination confirmation menu
	ui_manager.update_destination_confirmation(true, current_path.size())
	print("Placing path for %s" % building.name)

func cancel_placing():
	is_placing = false
	placing_for_building = null
	path_placement_line.clear_points()
	ui_manager.update_destination_confirmation(false, 0)
	print("Cancelled placing path.")

# Gets mouse input when expected
func _unhandled_input(event: InputEvent) -> void:
	# Left click
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.is_pressed():
		if is_placing:
			add_to_path(get_global_mouse_position())
