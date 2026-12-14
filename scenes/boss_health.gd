extends MarginContainer


var health_tween: Tween
var tween_duration: float = 0.6

@onready var boss_name: Label = $VBoxContainer/BossName
@onready var boss_health: TextureProgressBar = $VBoxContainer/BossHealth


func _ready() -> void:
	EventBus.boss_health_changed.connect(_on_boss_health_changed)


func _on_boss_health_changed(new_health: int) -> void:
	if health_tween:
		health_tween.kill()
	health_tween = create_tween().set_trans(Tween.TRANS_QUART).set_ease(Tween.EASE_OUT)
	health_tween.tween_property(boss_health, "value", new_health, tween_duration)
