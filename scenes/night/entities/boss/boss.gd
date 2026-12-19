class_name Boss
extends BaseEntity


func _enter_tree() -> void:
	GameManager.target_enemy = self


func _ready() -> void:
	health_component.health_changed.connect(_on_health_changed)
	health_component.died.connect(_on_died)
	
	health_component.set_max_health(stats.max_health)
	movement_component.set_movement_strategy(stats.movement_strategies[0])
	
	# Fix later, this will do for now
	await get_tree().physics_frame
	EventBus.boss_added.emit()


func _physics_process(_delta: float) -> void:
	if not active:
		return
	set_target_to_closest_troop()
	move_and_slide()
	
	if velocity.length() > 0.5:
		look_at(global_position + Vector3(velocity.x, 0, velocity.z))


func _on_health_changed(new_health: int) -> void:
	EventBus.boss_health_changed.emit(new_health)


func _on_died() -> void:
	EventBus.boss_died.emit()


func get_current_health() -> int:
	return health_component.current_health


func set_target_to_closest_troop() -> void:
	var current_troops := get_tree().get_nodes_in_group("troop")
	
	if current_troops.is_empty():
		movement_component.set_target_entity(null)
		return
	
	current_troops.sort_custom(func(a, b):
		return (global_position.distance_to(a.global_position) < 
			global_position.distance_to(b.global_position))
	)
	
	movement_component.set_target_entity(current_troops.get(0))


func get_stats() -> BossStats:
	return stats as BossStats
