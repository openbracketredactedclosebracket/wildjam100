class_name BillboardPivot
extends Node3D

var is_flipped: bool


func flip(flipped: bool) -> void:
	is_flipped = flipped
	rotation.y = PI * int(is_flipped)
