class_name Entity
extends Node2D

# Base class that buildings and units inherit from
@export var entity_name: String
@export var hp: float = 100.0
@export var max_hp: float = 100.0

func damage(amount: float):
	hp -= amount
	if hp <= 0:
		die()

# Just queue free for now
func die():
	queue_free()

func _process(delta: float) -> void:
	%ProgressBar.value = hp
	%ProgressBar.max_value = max_hp
