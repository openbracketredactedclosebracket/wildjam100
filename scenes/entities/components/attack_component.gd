class_name AttackComponent
extends Node

@export var movement_component: MovementComponent

var attacks: Array[AttackData]
var current_attack: AttackData

var can_attack: bool = false

@onready var attack_cooldown_timer: Timer = $AttackCooldownTimer


func _ready() -> void:
	movement_component.entered_attack_range.connect(_on_entered_attack_range)
	movement_component.exited_attack_range.connect(_on_exited_attack_range)
	
	# Wait a frame for attacks to be populated... surely this won't break everything
	await get_tree().physics_frame
	
	current_attack = attacks[0]
	attack_cooldown_timer.wait_time = current_attack.attack_cooldown


func _on_entered_attack_range() -> void:
	can_attack = true
	attack_cooldown_timer.start()


func _on_exited_attack_range() -> void:
	can_attack = false
	attack_cooldown_timer.stop()


func _on_attack_cooldown_timer_timeout() -> void:
	pass # Replace with function body.
	# Attack IDK HOW TO CODE AN ATTACK UHHHHHH
