class_name StompArea
extends Weapon


func _physics_process(delta: float) -> void:
	super._physics_process(delta)


func _on_timer_timeout() -> void:
	queue_free()
