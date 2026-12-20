class_name StompAttackData
extends AttackData


func execute(attacker: BaseEntity, target: Node3D) -> void:
	if not weapon_scene or not is_instance_valid(target):
		return
		
	var aoe: Node3D = weapon_scene.instantiate()
	attacker.get_tree().current_scene.add_child(aoe)
	
	aoe.set_damage(attack_damage)
	aoe.global_position = attacker.global_position + weapon_offset
	
	
