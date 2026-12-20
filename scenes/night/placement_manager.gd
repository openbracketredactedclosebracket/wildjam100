extends Node3D

var placing: bool = false
var troop_preview: Troop

var can_place: bool
var position_smoothing: float = 20.0


func _ready() -> void:
	EventBus.troop_selected.connect(_on_troop_selected)


func _physics_process(delta: float) -> void:
	if placing and troop_preview:
		var result: Dictionary = Util.check_raycast(get_viewport().get_mouse_position())
		if result.has("position") and result.has("collider") and result.collider.get_collision_layer() == 2:
			can_place = true
			troop_preview.global_position = \
				troop_preview.global_position.lerp(result.position, delta * position_smoothing)
		else:
			can_place = false


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
			if not is_instance_valid(troop_preview):
				return
			troop_preview.queue_free()
			placing = false
			
			var new_troop: Troop = troop_preview.duplicate()
			get_tree().current_scene.add_child(new_troop)
			new_troop.global_position = troop_preview.global_position
			EventBus.troop_placed.emit(new_troop)


func _on_troop_selected(troop_scene: PackedScene) -> void:
	troop_preview = troop_scene.instantiate()
	add_child(troop_preview)
	placing = true
