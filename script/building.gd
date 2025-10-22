class_name Building
extends Entity

# Either holds or produces units or goods.

# Training logic
@export var training_time: float = 1000.0 # in miliseconds
@export var default_training_time: float = 1000.0 # in miliseconds
@export var unit_trained: PackedScene # The unit that this factory will make
@export var destination_queue: Array[Vector2] # Picked when placing the building if it has a unit_produced
var trained_units: Array[Unit] # Tracks trained units to update pathing if changed
var is_started: bool = false

var path_placement_service: PathPlacementService

# Turn execution
func act():
	if is_started:
		# Spawn unit
		if training_time == 0 and unit_trained != null and destination_queue.size() > 0:
			spawn_unit()
		
		# Reduce training time
		%ActionProgressBar.max_value = default_training_time
		%ActionProgressBar.value = training_time
		training_time = move_toward(training_time, 0 , 1)

# Spawn a unit
func spawn_unit():
	var inst: Unit = unit_trained.instantiate()
	print("%s spawning %s" % [self.name, inst.name])
	inst.position = position
	inst.set_destination_queue(destination_queue)
	get_parent().add_child(inst)
	training_time = default_training_time

func start():
	is_started = true

func _process(delta: float) -> void:
	act()

func _on_building_select_btn_pressed() -> void:
	# If building produces units, call path placement service
	if is_started:
		path_placement_service.start_placing(self)
