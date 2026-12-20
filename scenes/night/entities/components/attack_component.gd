class_name AttackComponent
extends Node

signal attacked

@export var entity: BaseEntity
@export var animation_player: AnimationPlayer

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
	

func _physics_process(_delta: float) -> void:
	if not active: return
	
	if not current_attack: return
	
	if entity and entity.target_enemy:
		is_in_range = entity.global_position.distance_to(
			entity.target_enemy.global_position) < current_attack.attack_range


func set_current_attack() -> void:
	if attacks.is_empty():
		return
	
	# Hard coded to first attack, fix later
	current_attack = attacks[0]
	attack_cooldown_timer.wait_time = current_attack.attack_cooldown


func _on_entered_attack_range() -> void:
	var target_enemy := get_tree().get_first_node_in_group("enemy")
	if not target_enemy or target_enemy.get_current_health() <= 0:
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


func stomp_attack() -> void:
	
	pass


func melee_attack() -> void:
	# This is really bad... pls fix
	var sword: Node3D = _create_weapon()
	sword.velocity = entity.global_position.direction_to(entity.target_enemy.position) * 10
	await get_tree().create_timer(.2, false).timeout
	sword.velocity = -entity.global_position.direction_to(entity.target_enemy.position) * 10
	await get_tree().create_timer(.2, false).timeout
	if is_instance_valid(sword):
		sword.queue_free()


func ranged_attack() -> void:
	var arrow: Node3D = _create_weapon()
	if not arrow or not entity.target_enemy: return
	arrow.velocity = entity.global_position.direction_to(entity.target_enemy.position) * 10
	
	# Just in case it's not freed after some time...
	await get_tree().create_timer(5).timeout
	if is_instance_valid(arrow):
		arrow.queue_free()


func _create_weapon() -> Node3D:
	if not current_attack or not current_attack.weapon_scene or not is_instance_valid(entity.target_enemy):
		return
	var weapon: Node3D = current_attack.weapon_scene.instantiate()
	get_tree().current_scene.add_child(weapon)
	
	weapon.set_damage(current_attack.attack_damage)
	weapon.global_position = entity.global_position + current_attack.weapon_offset
	weapon.look_at(entity.target_enemy.position)
	return weapon


func _on_boss_died() -> void:
	attack_cooldown_timer.stop()


func set_attacks(p_attacks: Array[AttackData]) -> void:
	attacks = p_attacks
	set_current_attack()


func set_active(p_active: bool) -> void:
	active = p_active
