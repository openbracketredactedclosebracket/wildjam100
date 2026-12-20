class_name AttackComponent
extends Node

signal attacked

@export var entity: BaseEntity
var attacks: Array[AttackData] = []

var active: bool
var target: Node3D

var current_attack: AttackData
var is_in_range: bool = false:
	set(value):
		if is_in_range != value:
			is_in_range = value
			if is_in_range:
				_on_entered_attack_range()
			else:
				_on_exited_attack_range()

@onready var attack_cooldown_timer: Timer = $AttackCooldownTimer


func _ready() -> void:
	if not attacks.is_empty():
		set_current_attack(attacks[0])
	
	EventBus.boss_died.connect(_on_boss_died)


func _physics_process(_delta: float) -> void:
	if not active or not current_attack or not is_instance_valid(entity):
		return
	
	if not is_instance_valid(target):
		is_in_range = false
		return
		
	is_in_range = entity.global_position.distance_to(target.global_position) < current_attack.attack_range


func set_target(new_target: Node3D) -> void:
	target = new_target


func set_current_attack(attack_data: AttackData) -> void:
	current_attack = attack_data
	if current_attack:
		attack_cooldown_timer.wait_time = current_attack.attack_cooldown


func set_attack_by_index(index: int) -> void:
	if index >= 0 and index < attacks.size():
		set_current_attack(attacks[index])


func _on_entered_attack_range() -> void:
	if not _is_target_alive():
		return
	attack_cooldown_timer.start()
	attack()


func _on_exited_attack_range() -> void:
	attack_cooldown_timer.stop()


func _on_attack_cooldown_timer_timeout() -> void:
	if not _is_target_alive():
		attack_cooldown_timer.stop()
		return
	attack()


func attack() -> void:
	if not active or not current_attack or not _is_target_alive():
		return
	attacked.emit()


func execute_attack() -> void:
	if not active or not current_attack or not _is_target_alive():
		return
	current_attack.execute(entity, target)


func _is_target_alive() -> bool:
	if not is_instance_valid(target):
		return false
	if target.has_method("get_current_health"):
		return target.get_current_health() > 0
	return true


func _on_boss_died() -> void:
	attack_cooldown_timer.stop()


func set_attacks(p_attacks: Array[AttackData]) -> void:
	attacks = p_attacks
	if not attacks.is_empty():
		set_current_attack(attacks[0])


func set_active(p_active: bool) -> void:
	active = p_active
	if not active:
		attack_cooldown_timer.stop()
