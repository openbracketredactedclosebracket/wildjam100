class_name BossStats
extends Resource

@export var boss_name: String = "small guy"

@export var boss_model: PackedScene
@export var boss_offset: Vector3
@export var boss_scale: Vector3

@export var max_health: int = 50
@export var movement_speed: float = 0.0

@export var attacks: Array[AttackData]
