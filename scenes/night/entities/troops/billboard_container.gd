class_name BillboardContainer
extends Node3D

## Rotate the entire sprite around the origin (the sprite's feet rn :p)
@export_range(-180, 180, 1, "radians_as_degrees") var sprite_rotation: float = 0.0
## Upright position
@export var y_billboard: bool = false

var is_flipped: bool

func _process(_delta: float) -> void:
	global_rotation = get_viewport().get_camera_3d().global_rotation
	if is_flipped:
		rotate_object_local(Vector3.UP, PI)
	
	rotate_object_local(Vector3.FORWARD, sprite_rotation)


func flip(flipped: bool) -> void:
	is_flipped = flipped
