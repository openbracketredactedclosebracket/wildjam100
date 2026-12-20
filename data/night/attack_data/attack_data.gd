class_name AttackData
extends Resource

enum AttackType {
	MELEE,
	RANGED,
}

@export var attack_name: String = "Attack"
@export var attack_range: float = 5.0
@export var attack_damage: int = 5
@export var attack_cooldown: float = 1.0
@export var attack_type: AttackType

@export var weapon_scene: PackedScene
@export var weapon_offset: Vector3

@warning_ignore("unused_parameter")
func execute(attacker: BaseEntity, target: Node3D) -> void:
	push_warning("cannot attack :p")
