class_name MovementComponent
extends Node

@export var troop: Troop
@export var attack_component: AttackComponent

var speed: float = 10.0
var target_position: Vector3 = Vector3.ZERO

func _physics_process(delta: float) -> void:
	if troop.active:
		if troop.global_position.distance_to(target_position) > attack_component.attack_range:
			troop.velocity = troop.global_position.direction_to(target_position) * speed
		else:
			troop.velocity = lerp(troop.velocity, Vector3.ZERO, delta * 10)
