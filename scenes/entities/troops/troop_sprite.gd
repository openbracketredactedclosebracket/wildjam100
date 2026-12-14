extends Sprite3D
## I stole this off a godot 3 github proposal bc you can't rotate a billboard lol

@export var troop: Troop


# Rotation in radians
@export_range(-PI, PI) var sprite_rotation: float = 0.0
# Upright position (still rotateable)
@export var y_billboard: bool = false

func _process(_delta: float) -> void:
	# Get camera coordinates
	var cam: Camera3D = get_viewport().get_camera_3d()
	var look_pos: Vector3 = cam.global_position - cam.global_transform.basis.z
	
	# If billboard should be upright, look at camera, but at the height of the object itself
	if y_billboard:
		look_pos.y = global_position.y
	
	# First look directly at the camera, then rotate around own axis
	# Note: as an up axis here is camera's up, but one might want to use Vector3.UP instead
	look_at(-look_pos, cam.global_transform.basis.y)
	rotate_object_local(Vector3.FORWARD, sprite_rotation)
	
	if troop.velocity.dot(cam.global_transform.basis.x) > 0:
		flip_h = true
	elif troop.velocity.dot(cam.global_transform.basis.x) < 0:
		flip_h = false
