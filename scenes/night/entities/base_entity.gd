class_name BaseEntity
extends CharacterBody3D

var active: bool = false:
	set(value):
		active = value
		_on_active_changed()

@export var attack_component: AttackComponent
@export var movement_component: MovementComponent
@export var health_component: HealthComponent
@export var hurtbox_component: HurtboxComponent


func _on_active_changed() -> void:
	attack_component.set_active(active)
	movement_component.set_active(active)
	health_component.set_active(active)
	hurtbox_component.set_active(active)
