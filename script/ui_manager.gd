class_name UIManager
extends CanvasLayer

# Handles the UI

@export var placement_service: PlacementService
@export var path_placement_service: PathPlacementService

# --- PUBLIC FUNCTIONS --- #
# Called by other services
func update_destination_confirmation(show: bool, amount: int = 0):
	%DestQueueLengthLbl.text = "Destination queue length:\n%s" % amount
	%SetDestinationConfirmation.visible = show

# --- BUILDING BUTTONS --- #
func _on_supply_route_btn_pressed() -> void:
	pass # Replace with function body.

func _on_mineral_extractor_btn_pressed() -> void:
	pass # Replace with function body.

@export var training_center: PackedScene
func _on_training_center_btn_pressed() -> void:
	print("Placing training center - click pos to place.")
	placement_service.start_placing(training_center)


# --- DESTINATION BUTTONS --- #
func _on_place_btn_pressed() -> void:
	path_placement_service.finish_placing_path()

func _on_cancel_btn_pressed() -> void:
	path_placement_service.cancel_placing()
