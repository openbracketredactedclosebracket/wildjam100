class_name BillboardContainer
extends Node3D

var is_flipped: bool

func _process(_delta: float) -> void:
	global_rotation = get_viewport().get_camera_3d().global_rotation


func flip(flipped: bool) -> void:
	is_flipped = flipped
	for child in get_children():
		if child is Sprite3D:
			child.flip_h = is_flipped
		elif child is BillboardPivot:
			child.flip(is_flipped)
