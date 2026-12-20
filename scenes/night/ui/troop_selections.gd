extends VBoxContainer

const TROOP_SELECTION = preload("uid://ce54hdn21uj5x")

func _ready() -> void:
	for troop_scene in GameManager.troop_count:
		var temp_troop := troop_scene.instantiate() as Troop
		var new_troop_selection := TROOP_SELECTION.instantiate() as TroopSelection
		new_troop_selection.troop_stack = TroopStack.new()
		new_troop_selection.troop_stack.stats = temp_troop.stats
		new_troop_selection.troop_stack.quantity = GameManager.troop_count[troop_scene]
		new_troop_selection.troop_scene = troop_scene
		add_child(new_troop_selection)
		temp_troop.queue_free()
