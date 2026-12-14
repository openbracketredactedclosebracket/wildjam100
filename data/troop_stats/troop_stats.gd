class_name TroopStats
extends Resource

@export var troop_name: String = "Troop"

@export var troop_texture: Texture2D

@export var max_health: int = 50
@export var movement_speed: float = 10.0

@export var attacks: Array[AttackData]
