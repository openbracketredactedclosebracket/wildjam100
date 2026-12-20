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
	for child in get_all_children(self):
		if child is Sprite3D:
			child.flip_h = is_flipped
		elif child is BillboardPivot:
			child.flip(is_flipped)


func get_all_children(node) -> Array:
	var nodes : Array = []
	for n in node.get_children():
		if n.get_child_count() > 0:
			nodes.append(n)
			nodes.append_array(get_all_children(n))
		else:
			nodes.append(n)
	return nodes
