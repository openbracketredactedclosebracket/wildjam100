extends MarginContainer


var health_tween: Tween
var tween_duration: float = 0.6

@onready var boss_name: Label = $VBoxContainer/BossName
@onready var boss_health_bar: TextureProgressBar = $VBoxContainer/BossHealthBar
@onready var health_number: Label = $VBoxContainer/BossHealthBar/HealthNumber


func _ready() -> void:
	EventBus.boss_health_changed.connect(_on_boss_health_changed)
	EventBus.boss_added.connect(_on_boss_added)
	EventBus.boss_visible.connect(_on_boss_visible)
	
	visible = false


func _on_boss_health_changed(new_health: int) -> void:
	if health_tween:
		health_tween.kill()
	health_tween = create_tween().set_trans(Tween.TRANS_QUART).set_ease(Tween.EASE_OUT)
	health_tween.tween_property(boss_health_bar, "value", new_health, tween_duration)
	
	var target_boss := get_tree().get_first_node_in_group("boss")
	health_number.text = "%d/%d" % [
		target_boss.get_current_health(), 
		target_boss.stats.max_health]


func _on_boss_added() -> void:
	var target_boss := get_tree().get_first_node_in_group("boss")
	print("Boss added: %s" % target_boss.stats.entity_name)
	boss_name.text = target_boss.stats.entity_name
	boss_health_bar.max_value = target_boss.stats.max_health
	boss_health_bar.value = boss_health_bar.max_value
	
	health_number.text = "%d/%d" % [
		target_boss.get_current_health(), 
		target_boss.stats.max_health]


func _on_boss_visible() -> void:
	visible = true
