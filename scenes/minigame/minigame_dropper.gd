extends Node2D

const OBJECT = preload("res://scenes/minigame/minigame_object.tscn")

var to_be_dropped : MinigameObject
var speed : float = 15.0
var max_speed : float = 1500.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	spawn_new_object()

func _process(delta: float) -> void:
	if to_be_dropped != null:
		to_be_dropped.global_position.x = lerp(to_be_dropped.global_position.x, clamp(get_global_mouse_position().x, 50.0, 1100.0), speed * delta)

func _unhandled_input(event: InputEvent) -> void:
	if to_be_dropped != null:
		if event is InputEventMouseButton:
			if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
					to_be_dropped.drop()
					to_be_dropped = null
			

func spawn_new_object():
	print("spawning")
	to_be_dropped = OBJECT.instantiate()
	to_be_dropped.position = Vector2i(600, 0)
	add_child(to_be_dropped)
