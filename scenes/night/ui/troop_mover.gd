extends Control


@onready var cam: Camera3D = get_viewport().get_camera_3d()

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.is_pressed() and event.button_index == MOUSE_BUTTON_RIGHT:
			var raycast := Util.check_raycast(get_local_mouse_position(), 2)
			if raycast:
				move_selected_troops(raycast.position)


func move_selected_troops(pos: Vector3) -> void:
	var selected_troops := get_tree().get_nodes_in_group("selected_troop")
	var positions := line(pos, selected_troops.size())
	for i in selected_troops.size():
		selected_troops[i].move_to(positions[i])


func line(pos: Vector3, amount: int, max_per_line: int = 4, 
					spacing: float = 2.0) -> Array:
	var n_lines := ceili(amount / float(max_per_line))
	
	var x_half = floori(max_per_line / 2.0)
	if max_per_line % 2 == 0: x_half -= 0.5
	var y_half = floori(n_lines / 2.0)
	if n_lines % 2 == 0: y_half -= 0.5
	
	var y = -spacing * y_half
	var remaining: int = amount
	var positions: Array[Vector3] = []
	for i in n_lines:
		var n = min(max_per_line, remaining)
		var x = spacing * (-x_half + (max_per_line - n) / 2.0)
		for j in n:
			positions.append(pos + Vector3(x, 0, y).rotated(Vector3.UP, cam.global_rotation.y))
			x += spacing
			remaining -= 1
		y += spacing
	
	return positions
