class_name Arrow
extends Weapon

@export var crossbow_sprite: Sprite3D
@onready var billboard_container: BillboardContainer = $BillboardContainer


func _physics_process(delta: float) -> void:
	super._physics_process(delta)
	billboard_container.sprite_rotation = \
		Util.get_2d_direction_to(global_position, global_position + velocity).angle()


func _on_hitbox_component_area_entered(area: Area3D) -> void:
	if area is HurtboxComponent:
		queue_free()


func _on_timer_timeout() -> void:
	queue_free()
