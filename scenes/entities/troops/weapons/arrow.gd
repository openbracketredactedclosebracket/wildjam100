class_name Arrow
extends Weapon


func _on_hitbox_component_area_entered(area: Area3D) -> void:
	if area is HurtboxComponent:
		queue_free()
