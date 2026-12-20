extends Panel


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("help"):
		_on_help_changed()


func _on_help_changed() -> void:
	visible = not visible
