class_name EntityStats
extends Resource

@export var entity_name: String = "Troop"

@export var entity_texture: Texture2D
@export var weapon_texture: Texture2D
@export var entity_animation_library: AnimationLibrary

@export var max_health: int = 50
@export var movement_speed: float = 10.0

@export var attacks: Array[AttackData]
@export var movement_strategies: Array[MovementStrategy]
