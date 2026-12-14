class_name AttackComponent
extends Node

const ARROW = preload("uid://cg8whvo7j0l8r")

@export var movement_component: MovementComponent
@export var troop: Troop

var attacks: Array[AttackData]
var current_attack: AttackData

@onready var attack_cooldown_timer: Timer = $AttackCooldownTimer


func _ready() -> void:
	movement_component.entered_attack_range.connect(_on_entered_attack_range)
	movement_component.exited_attack_range.connect(_on_exited_attack_range)
	EventBus.boss_died.connect(_on_boss_died)
	
	# Wait a frame for attacks to be populated... surely this won't break anything
	await get_tree().physics_frame
	
	current_attack = attacks[0]
	attack_cooldown_timer.wait_time = current_attack.attack_cooldown


func _on_entered_attack_range() -> void:
	attack_cooldown_timer.start()
	attack()


func _on_exited_attack_range() -> void:
	attack_cooldown_timer.stop()


func _on_attack_cooldown_timer_timeout() -> void:
	attack()


func attack() -> void:
	var arrow: Node3D = ARROW.instantiate()
	get_tree().current_scene.add_child(arrow)
	arrow.global_position = troop.global_position
	arrow.velocity = troop.global_position.direction_to(troop.target_enemy.position) * 10


func _on_boss_died() -> void:
	attack_cooldown_timer.stop()
