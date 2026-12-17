class_name MovementComponent
extends Node

signal entered_attack_range
signal exited_attack_range

@export var troop: Troop
@export var attack_component: AttackComponent

var speed: float = 10.0
var target_position: Vector3 = Vector3.ZERO

var in_attack_range: bool

func _physics_process(delta: float) -> void:
	if not troop.active:
		return
	
	if troop.global_position.distance_to(target_position) > \
			attack_component.current_attack.attack_range:
		if in_attack_range:
			exited_attack_range.emit()
			in_attack_range = false
		
		# Move troop towards enemy, ignoring y direction
		var dir := troop.global_position.direction_to(target_position)
		troop.velocity = Vector3(dir.x, 0, dir.z) * speed
	else:
		if not in_attack_range:
			entered_attack_range.emit()
			in_attack_range = true
		troop.velocity = lerp(troop.velocity, Vector3.ZERO, delta * 10)
	
