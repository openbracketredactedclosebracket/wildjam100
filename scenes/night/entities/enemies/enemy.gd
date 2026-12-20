class_name Enemy
extends BaseEntity


func _ready() -> void:
	health_component.set_max_health(stats.max_health)
	health_component.died.connect(_on_died)


func _physics_process(_delta: float) -> void:
	if not active:
		return
	set_target_to_closest_troop()
	move_and_slide()
	
	if velocity.length() > 0.5:
		look_at(global_position + Vector3(velocity.x, 0, velocity.z))


func get_current_health() -> int:
	return health_component.current_health


func get_stats() -> EnemyStats:
	return stats as EnemyStats


func _on_active_changed() -> void:
	super._on_active_changed()
	$CollisionShape3D.disabled = not active
	movement_component.wander()


func set_target_to_closest_troop() -> void:
	movement_component.set_target_entity(_get_closest_troop())


func _get_closest_troop() -> Troop:
	var troops := get_tree().get_nodes_in_group("troop")
	if troops.is_empty():
		return
	
	troops.sort_custom(func(a, b):
		return (global_position.distance_to(a.global_position) < 
			global_position.distance_to(b.global_position))
	)
	return troops.get(0)


func _on_died() -> void:
	await get_tree().physics_frame
	queue_free()
