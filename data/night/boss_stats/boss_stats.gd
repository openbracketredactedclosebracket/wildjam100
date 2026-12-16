class_name BossStats
extends Resource

@export var boss_name: String = "small guy"

@export var boss_texture: Texture2D

@export var max_health: int = 50
@export var movement_speed: float = 0.0

@export var attacks: Array[AttackData]
