class_name Troop
extends BaseEntity


@export var billboard_container: BillboardContainer
@export var troop_sprite: Sprite3DOutlineShader
@export var weapon_pivot: Node3D


var target_enemy: Node3D:
	set(value):
		target_enemy = value
		_on_enemy_changed()

var is_mouse_inside: bool
var is_selected: bool
var last_valid_position: Vector3

var selected_color: Color = Color(0.15, 0.533, 1.0, 1.0)
var unselected_color: Color = Color(1.0, 1.0, 1.0, 1.0)

@onready var animation_tree: AnimationTree = $AnimationTree
@onready var cam: Camera3D = get_viewport().get_camera_3d()

func _ready() -> void:
	animation_tree.active = true
	
	attack_component.set_attacks(stats.attacks)
	attack_component.attacked.connect(_on_attacked)
	health_component.set_max_health(stats.max_health)
	health_component.died.connect(_on_died)
	
	target_enemy = get_closest_enemy()


func _physics_process(_delta: float) -> void:
	move_and_slide()
	_handle_sprite_flip()
	_handle_weapon_rotation()
	
	if velocity.length() > 0.5:
		animation_tree.set("parameters/transition/transition_request", "walk")
	else:
		animation_tree.set("parameters/transition/transition_request", "idle")


func _handle_weapon_rotation() -> void:
	if not target_enemy:
		weapon_pivot.rotation.z = 0
		return
	
	var dir := Util.get_2d_direction_to(global_position, target_enemy.global_position)
	weapon_pivot.rotation.z = Vector2(abs(dir.x), dir.y).angle()


func _handle_sprite_flip() -> void:
	if not target_enemy:
		return
	
	billboard_container.flip(global_position.direction_to(
		target_enemy.global_position).dot(
			cam.global_transform.basis.x) > 0)


func get_current_health() -> int:
	return health_component.current_health


func _on_enemy_changed() -> void:
	movement_component.set_target_entity(target_enemy)
	attack_component.set_target(target_enemy)


func _on_attacked() -> void:
	animation_tree.set(
		"parameters/attack_one_shot/request", 
		AnimationNodeOneShot.ONE_SHOT_REQUEST_FIRE)


func get_stats() -> TroopStats:
	return stats as TroopStats


func is_in_selection_box(box: Rect2) -> bool:
	if box.size:
		var p := cam.unproject_position(global_position)
		return box.has_point(p)
	
	return is_mouse_inside


func select() -> void:
	troop_sprite.set_instance_shader_parameter("line_color", selected_color)
	add_to_group("selected_troop")
	is_selected = true


func deselect() -> void:
	troop_sprite.set_instance_shader_parameter("line_color", unselected_color)
	remove_from_group("selected_troop")
	is_selected = false


func _on_mouse_entered() -> void:
	is_mouse_inside = true


func _on_mouse_exited() -> void:
	is_mouse_inside = false


func _on_active_changed() -> void:
	super._on_active_changed()
	$CollisionShape3D.disabled = not active
	set_target_to_closest_enemy()


func move_to(target_position: Vector3) -> void:
	movement_component.set_target_position(target_position)
	movement_component.set_movement_strategy(MoveToPointStrategy.new())


func set_target_to_closest_enemy() -> void:
	target_enemy = get_closest_enemy()


func get_closest_enemy() -> Enemy:
	var enemies := get_tree().get_nodes_in_group("enemy")
	if enemies.is_empty():
		return
	
	enemies.sort_custom(func(a, b):
		return (global_position.distance_to(a.global_position) < 
			global_position.distance_to(b.global_position))
	)
	return enemies.get(0)


func _on_died() -> void:
	GameManager.remove_troop_from_revolution(get_stats().troop_type)
	queue_free()
