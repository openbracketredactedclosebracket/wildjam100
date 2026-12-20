class_name MeleeAttackData
extends AttackData

@export var projectile_speed: float = 10.0

# This is the same as the ranged attack LOLLLL it's going to be invisible idc idc
func execute(attacker: BaseEntity, target: Node3D) -> void:
	if not weapon_scene or not is_instance_valid(target):
		return
		
	var sword: Node3D = weapon_scene.instantiate()
	attacker.get_tree().current_scene.add_child(sword)
	
	sword.set_damage(attack_damage)
	sword.global_position = attacker.global_position + weapon_offset
	sword.look_at(target.global_position)
	
	sword.velocity = attacker.global_position.direction_to(target.global_position) * projectile_speed
	
