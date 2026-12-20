extends VBoxContainer

const TROOP_SELECTION = preload("uid://ce54hdn21uj5x")

func _ready() -> void:
	for troop_scene in GameManager.troop_count:
		var new_troop_selection: TroopSelection = TROOP_SELECTION.instantiate()
		new_troop_selection.troop_stack.quantity = GameManager.all_troops[troop_scene]
		new_troop_selection.troop_scene = troop_scene
