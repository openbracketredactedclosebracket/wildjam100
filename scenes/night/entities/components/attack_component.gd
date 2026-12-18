class_name AttackComponent
extends Node

signal attacked

@export var movement_component: MovementComponent
@export var troop: Troop
@export var animation_player: AnimationPlayer
@export var billboard_container: BillboardContainer

var active: bool

var attacks: Array[AttackData]
var current_attack: AttackData

var current_weapon: Node3D

var is_in_range: bool = false:
	set(value):
		if is_in_range != value:
			if value == true:
				_on_entered_attack_range()
			else:
				_on_exited_attack_range()
		is_in_range = value

@onready var attack_cooldown_timer: Timer = $AttackCooldownTimer


func _ready() -> void:
	EventBus.boss_died.connect(_on_boss_died)
	
	set_current_attack()


func _physics_process(_delta: float) -> void:
	if not active: return
	
	if troop and troop.target_enemy:
		is_in_range = troop.global_position.distance_to(
			troop.target_enemy.global_position) < current_attack.attack_range


func set_current_attack() -> void:
	while attacks.is_empty():
		await get_tree().physics_frame
	
	current_attack = attacks[0]
	attack_cooldown_timer.wait_time = current_attack.attack_cooldown


func _on_entered_attack_range() -> void:
	if not GameManager.target_enemy or GameManager.target_enemy.get_current_health() <= 0:
		return
	attack_cooldown_timer.start()
	attack()


func _on_exited_attack_range() -> void:
	attack_cooldown_timer.stop()


func _on_attack_cooldown_timer_timeout() -> void:
	attack()


func attack() -> void:
	if not active: return
	attacked.emit()


func melee_attack() -> void:
	# This is really bad... pls fix
	var sword: Node3D = _create_weapon()
	sword.velocity = troop.global_position.direction_to(troop.target_enemy.position) * 10
	await get_tree().create_timer(.2, false).timeout
	sword.velocity = -troop.global_position.direction_to(troop.target_enemy.position) * 10
	await get_tree().create_timer(.2, false).timeout
	if is_instance_valid(sword):
		sword.queue_free()
	


func ranged_attack() -> void:
	var arrow: Node3D = _create_weapon()
	arrow.velocity = troop.global_position.direction_to(troop.target_enemy.position) * 10
	
	# Just in case it's not freed after some time...
	await get_tree().create_timer(5).timeout
	if is_instance_valid(arrow):
		arrow.queue_free()


func _create_weapon() -> Node3D:
	var weapon: Node3D = current_attack.weapon_scene.instantiate()
	get_tree().current_scene.add_child(weapon)
	
	weapon.set_damage(current_attack.attack_damage)
	weapon.global_position = troop.global_position + current_attack.weapon_offset
	weapon.look_at(troop.target_enemy.position)
	return weapon


func _on_boss_died() -> void:
	attack_cooldown_timer.stop()


func set_attacks(p_attacks: Array[AttackData]) -> void:
	attacks = p_attacks


func set_active(p_active: bool) -> void:
	active = p_active
