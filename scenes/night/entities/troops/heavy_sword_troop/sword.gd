class_name Sword
extends Weapon

@onready var billboard_container: BillboardContainer = $BillboardContainer


func flip(flipped) -> void:
	billboard_container.is_flipped = flipped
