class_name RangedAttackData
extends AttackData

@export var projectile_speed: float = 10.0

func execute(attacker: BaseEntity, target: Node3D) -> void:
	if not weapon_scene or not is_instance_valid(target):
		return
		
	var arrow: Node3D = weapon_scene.instantiate()
	attacker.get_tree().current_scene.add_child(arrow)
	
	arrow.set_damage(attack_damage)
	arrow.global_position = attacker.global_position + weapon_offset
	arrow.look_at(target.global_position)
	
	arrow.velocity = attacker.global_position.direction_to(target.global_position) * projectile_speed
	
