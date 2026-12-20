class_name Enemy
extends BaseEntity

@onready var animation_tree: AnimationTree = $AnimationTree

var target: Node3D:
	set(value):
		target = value
		_on_target_changed()

func _ready() -> void:
	if animation_tree:
		animation_tree.active = true
	health_component.set_max_health(stats.max_health)
	attack_component.set_attacks(stats.attacks)
	health_component.died.connect(_on_died)
	attack_component.attacked.connect(_on_attacked)


func _physics_process(_delta: float) -> void:
	if not active:
		return
	move_and_slide()
	
	if velocity.length() > 0.5:
		look_at(global_position + Vector3(velocity.x, 0, velocity.z))
	
	if velocity.length() > 0.5:
		animation_tree.set("parameters/transition/transition_request", "walk")
	else:
		animation_tree.set("parameters/transition/transition_request", "idle")


func get_current_health() -> int:
	return health_component.current_health


func get_stats() -> EnemyStats:
	return stats as EnemyStats


func _on_active_changed() -> void:
	super._on_active_changed()
	$CollisionShape3D.disabled = not active


func set_target_to_closest_troop() -> void:
	target = _get_closest_troop()


func _get_closest_troop() -> Troop:
	var troops := get_tree().get_nodes_in_group("troop")
	if troops.is_empty():
		return null
	
	troops.sort_custom(func(a, b):
		return (global_position.distance_to(a.global_position) < 
			global_position.distance_to(b.global_position))
	)
	return troops.get(0)


func _on_died() -> void:
	await get_tree().physics_frame
	queue_free()


func _on_attacked() -> void:
	animation_tree.set(
		"parameters/attack_one_shot/request", 
		AnimationNodeOneShot.ONE_SHOT_REQUEST_FIRE)


func _on_target_changed() -> void:
	movement_component.set_target_entity(target)
	attack_component.set_target(target)
	if is_instance_valid(target):
		movement_component.set_movement_strategy(ChaseStrategy.new())
	else:
		movement_component.set_movement_strategy(WanderStrategy.new())


func _on_aggro_area_3d_body_entered(body: Node3D) -> void:
	if not active:
		return
	if is_instance_valid(target):
		return
	if body.is_in_group("troop") and body is BaseEntity:
		target = body
		movement_component.set_movement_strategy(ChaseStrategy.new())


func _on_aggro_area_3d_body_exited(body: Node3D) -> void:
	if not active:
		return
	if body == target:
		target = null
		movement_component.set_movement_strategy(WanderStrategy.new())
