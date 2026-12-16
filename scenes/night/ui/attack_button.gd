extends Button


func _on_pressed() -> void:
	for troop: Troop in get_tree().get_nodes_in_group("troop"):
		troop.active = true
