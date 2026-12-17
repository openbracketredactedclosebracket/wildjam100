class_name Troop
extends CharacterBody3D

@export var attack_component: AttackComponent
@export var movement_component: MovementComponent
@export var health_component: HealthComponent
@export var hurtbox_component: HurtboxComponent
@export var billboard_container: BillboardContainer
@export var troop_sprite: Sprite3DOutlineShader

@export var stats: TroopStats

var entity_name: String

var target_enemy: Node3D:
	set(value):
		target_enemy = value
		_on_enemy_changed()

var active: bool = false

var last_valid_position: Vector3

@onready var animation_player: AnimationPlayer = $AnimationPlayer


func _ready() -> void:
	visible = false
	await get_tree().physics_frame
	
	entity_name = stats.troop_name
	attack_component.attacks = stats.attacks
	movement_component.speed = stats.movement_speed
	health_component.max_health = stats.max_health
	troop_sprite.texture = stats.troop_texture
	
	target_enemy = GameManager.target_enemy
	visible = true


func _physics_process(_delta: float) -> void:
	move_and_slide()
	_handle_sprite_flip()
	
	if animation_player.is_playing() and animation_player.current_animation == "attack":
		return
	if velocity.length() > 0.5:
		animation_player.play("walk")
	else:
		animation_player.play("idle")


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
	movement_component.target_position = target_enemy.global_position


func _on_input_event(_camera: Node, event: InputEvent, _event_position: Vector3, 
		_normal: Vector3, _shape_idx: int) -> void:
	if event is InputEventMouseButton:
		if event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
			GameManager.selected_troop = self
			last_valid_position = position
			EventBus.stats_show_requested.emit()
