class_name Troop
extends BaseEntity


@export var billboard_container: BillboardContainer
@export var troop_sprite: Sprite3DOutlineShader
@export var weapon_pivot: Node3D

var target_enemy: Node3D:
	set(value):
		target_enemy = value
		_on_enemy_changed()

var is_selected: bool
var last_valid_position: Vector3

@onready var animation_tree: AnimationTree = $AnimationTree

func _ready() -> void:
	animation_tree.active = true
	
	attack_component.set_attacks(stats.attacks)
	attack_component.attacked.connect(_on_attacked)
	health_component.set_max_health(stats.max_health)
	
	troop_sprite.texture = stats.entity_texture
	
	target_enemy = GameManager.target_enemy
	movement_component.set_movement_strategy(stats.movement_strategies[0])


func _physics_process(delta: float) -> void:
	move_and_slide()
	_handle_sprite_flip()
	_handle_weapon_rotation()
	if is_selected:
		Util.move_troop_to_mouse_position(self, delta)
	
	if velocity.length() > 0.5:
		animation_tree.set("parameters/transition/transition_request", "walk")
	else:
		animation_tree.set("parameters/transition/transition_request", "idle")


func _handle_weapon_rotation() -> void:
	var dir := Util.get_2d_direction_to(global_position, target_enemy.global_position)
	weapon_pivot.rotation.z = Vector2(abs(dir.x), dir.y).angle()


func _handle_sprite_flip() -> void:
	if not target_enemy:
		return
	
	var cam: Camera3D = get_viewport().get_camera_3d()
	billboard_container.flip(global_position.direction_to(
		target_enemy.global_position).dot(
			cam.global_transform.basis.x) > 0)


func get_current_health() -> int:
	return health_component.current_health


func _on_enemy_changed() -> void:
	movement_component.set_target_entity(target_enemy)


func _on_input_event(_camera: Node, event: InputEvent, _event_position: Vector3, 
		_normal: Vector3, _shape_idx: int) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:
			if event.pressed:
				is_selected = true
				GameManager.selected_troop = self
				last_valid_position = position
				EventBus.stats_show_requested.emit()
			else:
				is_selected = false

func _on_attacked() -> void:
	animation_tree.set("parameters/attack_one_shot/request", AnimationNodeOneShot.ONE_SHOT_REQUEST_FIRE)


func get_stats() -> TroopStats:
	return stats as TroopStats
