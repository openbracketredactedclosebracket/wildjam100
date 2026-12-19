class_name TroopStats
extends EntityStats

enum TroopClass {
	MELEE,
	RANGED,
}

@export var troop_class: TroopClass

## Not used for the actual troop, but used for getting sprites for the day mini-game.
@export var troop_texture: Texture2D
