class_name BaseEntity
extends CharacterBody3D

@export var stats: EntityStats

@export var attack_component: AttackComponent
@export var movement_component: MovementComponent
@export var health_component: HealthComponent
@export var hurtbox_component: HurtboxComponent

var active: bool = false:
	set(value):
		active = value
		_on_active_changed()

@onready var components: Array = [
	attack_component, movement_component, health_component, hurtbox_component
]

func _ready() -> void:
	stats = stats.duplicate(true)


func _on_active_changed() -> void:
	for component: Node in components:
		if component and component.has_method("set_active"):
			component.set_active(active)
