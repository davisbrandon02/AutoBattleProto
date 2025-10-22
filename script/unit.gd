class_name Unit
extends Entity

# All unit combat stats
@export var side: int = 0
@export var attack_damage: float = 20.0
var attack_cooldown: int = 0 # time in ticks (milliseconds)
@export var default_attack_cooldown: int = 600
@export var range: float = 50.0
# When a unit takes damage, its move speed is halved. It slowly ticks back up over time.
@export var move_speed: float = 5.0
@export var default_move_speed: float = 5.0

# All units inherit from this unit
var cur_dest # Vector2
var dest_queue: Array[Vector2]
var cur_target: Unit

# All units (except aircraft) MUST stop and engage any enemies in their range immediately.
# If a unit has recently been engaged, they will move at half speed.

func _process(delta: float) -> void:
	act()

func act():
	%ProgressBar.value = hp
	%ProgressBar.max_value = max_hp
	
	# If current target is in range and weapon is not on cooldown, fire
	if cur_target and position.distance_to(cur_target.position) < range:
		# Look at target if within range
		%Sprite.look_at(cur_target.position)
		if attack_cooldown == 0:
			attack(cur_target)
	else:
		# See if any other enemies are within range and set them as the new target
		var enemy: Unit = get_nearest_enemy_in_range()
		if enemy != null:
			cur_target = enemy
	
	# Move to destination position
	if cur_dest != null:
		# If already at the destination, pop destination
		# If there is a next destination in the queue, make that the new current destination
		if position.distance_to(cur_dest) < 5:
			cur_dest = dest_queue.pop_front()
		else:
			# Move toward destination
			%Sprite.look_at(cur_dest)
			position += position.direction_to(cur_dest) * move_speed
		
		
		# If no destination and player controlled, just stand there
	# If no destination position and not player controlled, get an action from the AI
	
	# Reduce attack cooldown and move the move speed back up
	move_speed = move_toward(move_speed, default_move_speed, .1)
	attack_cooldown = move_toward(attack_cooldown, 0, 1)

func attack(target: Unit):
	target.damage(attack_damage)
	attack_cooldown = default_attack_cooldown

# Override from Entity
func damage(amount: float):
	# Halve movement speed (later only ZOC units will do this)
	move_speed = move_speed / 2
	hp -= amount
	if hp <= 0:
		die()

# Set directly by the building that is producing this unit
func set_destination_queue(dq: Array[Vector2]):
	cur_dest = dq[0]
	if dq.size() > 1:
		dest_queue = dq.slice(1)

# Check units in RangeArea, return nearest
func get_nearest_enemy_in_range():
	var bodies = %RangeArea.get_overlapping_bodies()
	var nearest = null
	for unit_body in bodies:
		# Ignore self
		if unit_body != self.get_node("UnitBody"):
			var unit: Unit = unit_body.get_parent()
			if nearest == null or position.distance_to(unit.position) < position.distance_to(nearest.position):
				nearest = unit
	return nearest
# implement furthest, strongest, etc

# Initialize required stuff
func _ready() -> void:
	pass
