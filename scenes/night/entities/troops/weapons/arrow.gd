class_name Arrow
extends Weapon

@onready var billboard_container: BillboardContainer = $BillboardContainer

func _on_hitbox_component_area_entered(area: Area3D) -> void:
	if area is HurtboxComponent:
		queue_free()


func flip(flipped) -> void:
	billboard_container.is_flipped = flipped
