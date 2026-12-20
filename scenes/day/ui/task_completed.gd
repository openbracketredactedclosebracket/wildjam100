extends PanelContainer


@onready var texture_rect: TextureRect = $MarginContainer/HBoxContainer/TroopType/TextureRect

var fade_tween: Tween

func set_texture(texutre: Texture2D) -> void:
	texture_rect.texture = texutre

func _on_timer_timeout() -> void:
	fade_tween = create_tween()
	fade_tween.tween_property(self, "modulate:a", 0, 0.5)
	await fade_tween.finished
	queue_free()
