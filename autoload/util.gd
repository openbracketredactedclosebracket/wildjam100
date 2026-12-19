extends Node


func get_2d_direction_to(from: Vector3, to: Vector3) -> Vector2:
	var cam = get_viewport().get_camera_3d()
	if not is_instance_valid(cam):
		push_error("Util: 3D Camera not found.")
		return Vector2.INF
	return cam.unproject_position(from).direction_to(cam.unproject_position(to))


func move_troop_to_mouse_position(troop: Troop, delta: float) -> void:
	var position_smoothing: float = 20.0
	
	var result = check_raycast(get_viewport().get_mouse_position(), 2)
	
	if result.has("position"):
		troop.global_position = troop.global_position.lerp(result.position, delta * position_smoothing)


func check_raycast(mouse_pos: Vector2, collision_mask: int = 2) -> Dictionary:
	var camera := get_viewport().get_camera_3d()
	
	# Where the raycast starts, mouse 3D position based on the camera's plane
	var origin := camera.project_ray_origin(mouse_pos)
	# Raycast end position, starting at mouse position and forward in camera direction
	var end := origin + camera.project_ray_normal(mouse_pos) * 1000.0
	
	var space_state = camera.get_world_3d().direct_space_state
	var query = PhysicsRayQueryParameters3D.create(origin, end)
	# Placeable collision mask
	query.collision_mask = collision_mask
	return space_state.intersect_ray(query)
