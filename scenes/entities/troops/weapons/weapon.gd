class_name Weapon
extends Node3D

@export var hitbox_component: HitboxComponent

var velocity: Vector3


func _physics_process(delta: float) -> void:
	position += velocity * delta


func set_damage(damage: int) -> void:
	hitbox_component.damage = damage
