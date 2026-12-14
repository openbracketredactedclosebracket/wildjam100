class_name Troop
extends CharacterBody3D


var speed: float = 10.0

var active: bool = false


func _physics_process(_delta: float) -> void:
	if active:
		velocity = global_position.direction_to(Vector3.ZERO) * speed
		move_and_slide()
