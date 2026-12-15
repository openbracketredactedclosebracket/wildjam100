extends Node3D

const TROOP = preload("uid://7mjt5q1c1158")

var placing: bool = false
var troop_preview: Troop


func _ready() -> void:
	EventBus.troop_selected.connect(_on_troop_selected)


func _physics_process(_delta: float) -> void:
	if placing and troop_preview:
		var mouse_pos := get_viewport().get_mouse_position()
		var camera := get_viewport().get_camera_3d()
		
		# Where the raycast starts, mouse 3D position based on the camera's plane
		var origin := camera.project_ray_origin(mouse_pos)
		# Raycast end position, starting at mouse position and forward in camera direction
		var end := origin + camera.project_ray_normal(mouse_pos) * 1000.0
		
		var space_state = get_world_3d().direct_space_state
		var query = PhysicsRayQueryParameters3D.create(origin, end)
		# Placeable collision mask
		query.collision_mask = 2
		var result = space_state.intersect_ray(query)
		
		if result.has("position"):
			troop_preview.global_position = result.position


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
			if not is_instance_valid(troop_preview):
				return
			troop_preview.queue_free()
			placing = false
			
			var new_troop: Troop = TROOP.instantiate()
			get_tree().current_scene.add_child(new_troop)
			new_troop.stats = troop_preview.stats
			new_troop.global_position = troop_preview.global_position
			EventBus.troop_placed.emit()


func _on_troop_selected() -> void:
	troop_preview = TROOP.instantiate()
	add_child(troop_preview)
	troop_preview.stats = GameManager.troop_selection.troop_stack.stats
	placing = true
