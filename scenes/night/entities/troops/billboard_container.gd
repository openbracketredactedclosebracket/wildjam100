class_name BillboardContainer
extends Node3D

## Rotate the entire sprite around the origin
@export_range(-180, 180, 1, "radians_as_degrees") var sprite_rotation: float = 0.0

var is_flipped: bool

func _process(_delta: float) -> void:
	global_rotation = get_viewport().get_camera_3d().global_rotation
	rotate_object_local(Vector3.FORWARD, sprite_rotation)


func flip(flipped: bool) -> void:
	is_flipped = flipped
	for child in get_children():
		if child is Sprite3D:
			child.flip_h = is_flipped
		elif child is BillboardPivot:
			child.flip(is_flipped)
