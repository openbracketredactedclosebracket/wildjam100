extends Node2D

const OBJECT = preload("res://scenes/day/minigame_object.tscn")

var to_be_dropped : MinigameObject
var has_dropped : bool = false
@export var speed : float = 15.0
@export var max_speed : float = 1500.0

signal finished_dropping

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	AudioManager.play_music("uid://bq1vkf3svcsqf")
	AudioManager.set_music_reverb(false)
	spawn_new_object()
	finished_dropping.connect(_on_finished_dropping)

func _process(delta: float) -> void:
	#if to_be_dropped != null:
	#	if not to_be_dropped.dropping:
	#		to_be_dropped.global_position.x = lerp(to_be_dropped.global_position.x, clamp(get_global_mouse_position().x, 180.0, 1100.0), speed * delta)
	#	
	#	else:
	#		if not has_dropped:
	#			if to_be_dropped.linear_velocity.length() > 10.0:
	#				has_dropped = true
	#		elif to_be_dropped.linear_velocity.length() < 5.0 && MinigameManager.all_objects_stop_moving():
	#			to_be_dropped = null
	#			has_dropped = false
	#			finished_dropping.emit()
	#
	#elif has_dropped:
	#	if MinigameManager.all_objects_stop_moving():
	#		to_be_dropped = null
	#		has_dropped = false
	#		finished_dropping.emit()
	
	if is_instance_valid(to_be_dropped) and not to_be_dropped.dropping:
		to_be_dropped.global_position.x = lerp(to_be_dropped.global_position.x, clamp(get_global_mouse_position().x, 180.0, 1100.0), speed * delta)
	elif has_dropped:
		if MinigameManager.all_objects_stop_moving():
			to_be_dropped = null
			has_dropped = false
			finished_dropping.emit()

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("go_to_night"):
		SceneLoader.load_scene("uid://c5guxclukn7v6")
	if is_instance_valid(to_be_dropped) and not to_be_dropped.dropping:
		if event is InputEventMouseButton:
			if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
				to_be_dropped.drop()
				has_dropped = true
				MinigameManager.add_to_objects(to_be_dropped)
	if event is InputEventKey and event.pressed:
			if event.keycode == KEY_Q:
				MinigameManager.rotate_gravity(-PI/2.0)
			elif event.keycode == KEY_E:
				MinigameManager.rotate_gravity((PI/2.0))
			
	
	
	#if to_be_dropped != null:
	#	if event is InputEventMouseButton:
	#		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
	#			to_be_dropped.drop()
	#	if event is InputEventKey and event.pressed:
	#		if event.keycode == KEY_Q:
	#			MinigameManager.rotate_gravity(-PI/2.0)
	#		elif event.keycode == KEY_E:
	#			MinigameManager.rotate_gravity((PI/2.0))
	#		

func _on_finished_dropping():
	await get_tree().create_timer(1.0).timeout
	spawn_new_object()

func spawn_new_object():
	AudioManager.play_sfx("uid://b7s7qk5r35wxi")
	to_be_dropped = OBJECT.instantiate()
	to_be_dropped.position = Vector2i(clamp(get_global_mouse_position().x, 180.0, 1100.0), 300)
	add_child(to_be_dropped)
