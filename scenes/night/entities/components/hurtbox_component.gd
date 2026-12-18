class_name HurtboxComponent
extends Area3D


@export var health_component: HealthComponent

var active: bool


func _on_area_entered(area: Area3D) -> void:
	if area is HitboxComponent:
		health_component.take_damage(area.damage)


func set_active(p_active: bool) -> void:
	active = p_active
