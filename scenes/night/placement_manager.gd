extends Node3D

var placing: bool = false
var troop_preview: Troop


func _ready() -> void:
	EventBus.troop_selected.connect(_on_troop_selected)


func _physics_process(delta: float) -> void:
	if placing and troop_preview:
		Util.move_troop_to_mouse_position(troop_preview, delta)


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
			if not is_instance_valid(troop_preview):
				return
			troop_preview.queue_free()
			placing = false
			
			var new_troop: Troop = GameManager.troop_selection.troop_scene.instantiate()
			get_tree().current_scene.add_child(new_troop)
			new_troop.global_position = troop_preview.global_position
			EventBus.troop_placed.emit()


func _on_troop_selected() -> void:
	troop_preview = GameManager.troop_selection.troop_scene.instantiate()
	add_child(troop_preview)
	placing = true
