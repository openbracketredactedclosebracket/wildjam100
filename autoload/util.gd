extends Node


func get_2d_direction_to(from: Vector3, to: Vector3) -> Vector2:
	var cam = get_viewport().get_camera_3d()
	if not is_instance_valid(cam):
		push_error("Util: 3D Camera not found.")
		return Vector2.INF
	return cam.unproject_position(from).direction_to(cam.unproject_position(to))
