extends Control

var is_shift_held: bool = false
var is_selecting: bool = false
var starting_mouse_pos: Vector2
var selection_box: Rect2

@onready var stats_container: MarginContainer = $"../StatsContainer"


func _unhandled_input(event: InputEvent) -> void:
	# Checks whether the Shift key is held down or not
	if event.is_action_pressed("troop_select"):
		is_shift_held = true
	if event.is_action_released("troop_select"):
		is_shift_held = false
		queue_redraw()
	
	if is_shift_held and event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:
			if event.is_pressed():
				starting_mouse_pos = event.position
				is_selecting = true
				visible = true
			else:
				is_selecting = false
				if starting_mouse_pos.is_equal_approx(event.position):
					selection_box = Rect2(event.position, Vector2.ZERO)
					update_selected_units()
				if get_tree().get_node_count_in_group("selected_troop") == 1:
					stats_container.show_stats(get_tree().get_first_node_in_group("selected_troop"))
				else:
					stats_container.hide_stats()
				queue_redraw()
	
	if is_selecting and event is InputEventMouseMotion:
		var x_min := minf(starting_mouse_pos.x, event.position.x)
		var y_min := minf(starting_mouse_pos.y, event.position.y)
		
		selection_box = Rect2(x_min, y_min,
			maxf(starting_mouse_pos.x, event.position.x) - x_min,
			maxf(starting_mouse_pos.y, event.position.y) - y_min
		)
		queue_redraw()
		update_selected_units()


func _draw() -> void:
	if not is_selecting:
		return
	
	draw_rect(selection_box, Color(0.068, 0.396, 0.072, 0.443))
	draw_rect(selection_box, Color(0.105, 0.55, 0.112, 1.0), false, 5.0)


func update_selected_units() -> void:
	for troop: Troop in get_tree().get_nodes_in_group("troop"):
		if troop.is_in_selection_box(selection_box):
			troop.select()
		else:
			troop.deselect()
