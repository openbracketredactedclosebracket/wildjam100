class_name TroopStats
extends Resource

@export var troop_name: String = "Troop"

@export_group("Textures")
@export var troop_texture: Texture2D
@export var weapon_texture: Texture2D
@export var projectile_texture: Texture2D

@export_group("")
@export var max_health: int = 50
@export var movement_speed: float = 10.0

@export var attack_range: float = 5.0
@export var attack_damage: int = 5
@export var attack_cooldown: float = 1.0
