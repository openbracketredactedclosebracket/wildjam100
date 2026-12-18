class_name MovementComponent
extends Node

signal entered_attack_range
signal exited_attack_range

@export var troop: Troop
@export var attack_component: AttackComponent
@export var navigation_agent_3d: NavigationAgent3D

var speed: float = 10.0
var target_entity: CharacterBody3D

var in_attack_range: bool

func _physics_process(delta: float) -> void:
	if not troop.active or not target_entity:
		return
	
	navigation_agent_3d.target_position = target_entity.global_position
	navigation_agent_3d.target_desired_distance = attack_component.current_attack.attack_range
	
	if not navigation_agent_3d.is_navigation_finished():
		if in_attack_range:
			in_attack_range = false
			exited_attack_range.emit()
		
		var destination := navigation_agent_3d.get_next_path_position()
		var direction = troop.global_position.direction_to(destination)
		
		troop.velocity = Vector3(direction.x, 0, direction.z) * speed
	else:
		if not in_attack_range:
			in_attack_range = true
			entered_attack_range.emit()
		troop.velocity = lerp(troop.velocity, Vector3.ZERO, delta * 10)


func set_speed(p_speed: float = 10.0) -> void:
	speed = p_speed


func set_target_entity(entity: CharacterBody3D) -> void:
	target_entity = entity
