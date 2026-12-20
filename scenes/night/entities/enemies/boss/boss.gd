class_name Boss
extends Enemy


func _ready() -> void:
	health_component.health_changed.connect(_on_health_changed)
	health_component.died.connect(_on_died)
	await get_tree().physics_frame
	EventBus.boss_added.emit()


func _on_health_changed(new_health: int) -> void:
	EventBus.boss_health_changed.emit(new_health)


func _on_died() -> void:
	EventBus.boss_died.emit()


func _on_visible_on_screen_notifier_3d_screen_entered() -> void:
	EventBus.boss_visible.emit()
