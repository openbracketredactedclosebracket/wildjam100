class_name Troop
extends BaseEntity


@export var billboard_container: BillboardContainer
@export var troop_sprite: Sprite3DOutlineShader

@export var stats: TroopStats

var target_enemy: Node3D:
	set(value):
		target_enemy = value
		_on_enemy_changed()

var active: bool = false

var last_valid_position: Vector3

@onready var animation_tree: AnimationTree = $AnimationTree

func _ready() -> void:
	attack_component.set_attacks(stats.attacks)
	attack_component.attacked.connect(_on_attacked)
	movement_component.set_speed(stats.movement_speed)
	health_component.set_max_health(stats.max_health)
	
	troop_sprite.texture = stats.entity_texture
	
	target_enemy = GameManager.target_enemy


func _physics_process(_delta: float) -> void:
	move_and_slide()
	_handle_sprite_flip()
	
	if velocity.length() > 0.5:
		animation_tree.set("parameters/Transition/transition_request", "walk")
	else:
		animation_tree.set("parameters/Transition/transition_request", "idle")


func _handle_sprite_flip() -> void:
	if not target_enemy:
		return
	
	var cam: Camera3D = get_viewport().get_camera_3d()
	billboard_container.flip(
		global_position.direction_to(
			target_enemy.global_position).dot(
				cam.global_transform.basis.x) > 0)


func get_current_health() -> int:
	return health_component.current_health


func _on_enemy_changed() -> void:
	movement_component.set_target_entity(target_enemy)


func _on_input_event(_camera: Node, event: InputEvent, _event_position: Vector3, 
		_normal: Vector3, _shape_idx: int) -> void:
	if event is InputEventMouseButton:
		if event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
			GameManager.selected_troop = self
			last_valid_position = position
			EventBus.stats_show_requested.emit()


func _on_attacked() -> void:
	animation_tree.set("parameters/OneShot/request", AnimationNodeOneShot.ONE_SHOT_REQUEST_FIRE)
