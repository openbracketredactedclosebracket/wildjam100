class_name HealthComponent
extends Node

signal health_changed(new_health: int)
signal died

@export var max_health: int = 100
var current_health: int
var active: bool

func take_damage(damage: int) -> void:
	if not active: return
	current_health -= damage
	current_health = clamp(current_health, 0, max_health)
	health_changed.emit(current_health)
	if current_health <= 0:
		died.emit()


func set_max_health(p_max_health: int, set_health_full: bool = true) -> void:
	max_health = p_max_health
	if set_health_full:
		current_health = max_health


func set_active(p_active: bool) -> void:
	active = p_active
