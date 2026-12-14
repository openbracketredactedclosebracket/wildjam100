extends MarginContainer


@onready var boss_name: Label = $VBoxContainer/BossName
@onready var boss_health: TextureProgressBar = $VBoxContainer/BossHealth


func _ready() -> void:
	EventBus.boss_health_changed.connect(_on_boss_health_changed)


func _on_boss_health_changed(new_health: int) -> void:
	boss_health.value = new_health
