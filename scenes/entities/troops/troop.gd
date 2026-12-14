class_name Troop
extends CharacterBody3D

@export var attack_component: AttackComponent
@export var movement_component: MovementComponent
@export var health_component: HealthComponent
@export var hurtbox_component: HurtboxComponent

@export var stats: TroopStats

var entity_name: String

var target_enemy: Node3D:
	set(value):
		target_enemy = value
		_on_enemy_changed()

var active: bool = false


func _ready() -> void:
	entity_name = stats.troop_name
	
	attack_component.attack_range = stats.attack_range
	attack_component.attack_damage = stats.attack_damage
	attack_component.attack_cooldown = stats.attack_cooldown
	
	movement_component.speed = stats.movement_speed
	
	health_component.max_health = stats.max_health


func _physics_process(_delta: float) -> void:
	move_and_slide()


func _on_enemy_changed() -> void:
	movement_component.target_position = target_enemy.global_position
