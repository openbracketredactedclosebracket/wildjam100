extends Area3D


const SPEED = 5.0

var velocity: Vector3


func _physics_process(delta: float) -> void:
	position += velocity * delta


func _on_area_entered(area: Area3D) -> void:
	if area is HurtboxComponent:
		queue_free()
