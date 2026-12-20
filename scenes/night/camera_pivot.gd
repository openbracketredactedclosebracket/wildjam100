extends Node3D



var original_position: Vector3
var original_rotation: float
var original_zoom: float

var move_speed: float = 36.0
var move_target: Vector3

var rotation_speed: float = 50.0
var rotation_target: float

var zoom_speed: float = 200.0
var zoom_target: float
var min_zoom = 20.0
var max_zoom = 50.0

var position_smoothing: float = 10.0
var rotation_smoothing: float = 10.0
var zoom_smoothing: float = 10.0

var smoothing_multiplier: float = 1.0

var mouse_sensitivity: float = 0.2

@onready var camera_3d: Camera3D = $Camera3D
@onready var reset_timer: Timer = $ResetTimer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	move_target = camera_3d.position
	rotation_target = rotation_degrees.y
	zoom_target = camera_3d.size
	
	original_position = camera_3d.position
	original_rotation = rotation_degrees.y
	original_zoom = camera_3d.size


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var movement_direction := Input.get_vector("camera_left", "camera_right", "camera_up", "camera_down")
	move_target += move_speed * Vector3(movement_direction.x, 0, movement_direction.y) * delta
	camera_3d.position = camera_3d.position.lerp(
		move_target, delta * position_smoothing * smoothing_multiplier)
	
	var rotation_direction := (int(Input.is_action_just_pressed("camera_rotate_right")) - 
		int(Input.is_action_just_pressed("camera_rotate_left")))
	rotation_target += rotation_direction * 90.0
	rotation_degrees.y = lerpf(
		rotation_degrees.y, rotation_target, delta * rotation_smoothing * smoothing_multiplier)
	
	var zoom_direction := int(Input.is_action_just_released("camera_zoom_out")) - \
		int(Input.is_action_just_released("camera_zoom_in"))
	zoom_target += zoom_direction * zoom_speed * delta
	zoom_target = clampf(zoom_target, min_zoom, max_zoom)
	camera_3d.size = lerpf(
		camera_3d.size, zoom_target, delta * zoom_smoothing * smoothing_multiplier)


func restart_timer() -> void:
	reset_timer.start()


## Resets the camera to the default position.
func _on_reset_timer_timeout() -> void:
	# Reset to a reasonable multiple of the rotation before lerping back to original
	rotation_degrees.y = wrapf(rotation_degrees.y, -180, 180)
	
	move_target = original_position
	rotation_target = original_rotation
	zoom_target = original_zoom
	
	smoothing_multiplier = 0.5
	await get_tree().create_timer(1).timeout
	smoothing_multiplier = 1.0


func _input(_event: InputEvent) -> void:
	# Doing literally any input will restart the reset timer
	restart_timer()
