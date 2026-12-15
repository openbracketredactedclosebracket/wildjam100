extends MarginContainer


var show_tween: Tween
var base_position: Vector2
var tween_time: float = 0.5

@onready var troop_name_label: Label = %TroopNameLabel
@onready var troop_class_label: Label = %TroopClassLabel
@onready var troop_health_bar: ProgressBar = %TroopHealthBar
@onready var troop_health_label: Label = %TroopHealthLabel
@onready var troop_movement_label: Label = %TroopMovementLabel
@onready var troop_range_label: Label = %TroopRangeLabel
@onready var troop_attack_label: Label = %TroopAttackLabel
@onready var troop_cooldown_label: Label = %TroopCooldownLabel


func _ready() -> void:
	EventBus.stats_show_requested.connect(show_stats)
	EventBus.stats_hide_requested.connect(hide_stats)
	set_anchors_and_offsets_preset(Control.PRESET_TOP_RIGHT)
	base_position = position
	position -= Vector2(0, size.y)


func show_stats() -> void:
	if show_tween:
		show_tween.kill()
	
	var troop := GameManager.selected_troop
	
	# Populate labels with information about the currently selected troop
	troop_name_label.text = troop.stats.troop_name
	troop_class_label.text = \
		(TroopStats.TroopClass.find_key(troop.stats.troop_class) as String).capitalize()
	troop_health_bar.max_value = troop.stats.max_health
	troop_health_bar.value = troop.get_current_health()
	troop_health_label.text = "%d/%d" % [troop.get_current_health(), troop.stats.max_health]
	troop_movement_label.text = "%.1f m/s" % troop.stats.movement_speed
	troop_range_label.text = str(troop.stats.attacks[0].attack_range)
	troop_attack_label.text = str(troop.stats.attacks[0].attack_damage)
	troop_cooldown_label.text = "%.1f sec" % troop.stats.attacks[0].attack_cooldown
	
	show_tween = create_tween().set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_QUAD)
	show_tween.tween_property(self, "position", base_position, tween_time)


func hide_stats() -> void:
	if show_tween:
		show_tween.kill()
	show_tween = create_tween().set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_QUAD)
	show_tween.tween_property(self, "position", base_position - Vector2(0, size.y), tween_time)


func _on_close_button_pressed() -> void:
	hide_stats()
