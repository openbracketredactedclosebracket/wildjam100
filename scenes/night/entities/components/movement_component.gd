class_name MovementComponent
extends Node

signal entered_attack_range
signal exited_attack_range

@export var troop: Troop
@export var attack_component: AttackComponent

var speed: float = 10.0
var target_entity: CharacterBody3D

var in_attack_range: bool

func _physics_process(delta: float) -> void:
	if not troop.active:
		return
	
	if troop.global_position.distance_to(target_entity.global_position) > \
			attack_component.current_attack.attack_range:
		if in_attack_range:
			in_attack_range = false
			exited_attack_range.emit()
		
		# Move troop towards enemy, ignoring y direction
		var dir := troop.global_position.direction_to(target_entity.global_position)
		troop.velocity = Vector3(dir.x, 0, dir.z) * speed
	else:
		if not in_attack_range:
			in_attack_range = true
			entered_attack_range.emit()
		troop.velocity = lerp(troop.velocity, Vector3.ZERO, delta * 10)


func set_speed(p_speed: float = 10.0) -> void:
	speed = p_speed


func set_target_entity(entity: CharacterBody3D) -> void:
	target_entity = entity
