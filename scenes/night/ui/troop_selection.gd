class_name TroopSelection
extends Button

@export var troop_name: Label
@export var quantity: Label

@export var troop_stack: TroopStack
@export var troop_scene: PackedScene


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	EventBus.troop_placed.connect(_on_troop_placed)
	troop_stack = troop_stack.duplicate()
	
	var temp_troop := troop_scene.instantiate() as Troop
	troop_name.text = temp_troop.get_stats().entity_name
	
	quantity.text = str(troop_stack.quantity)

func _on_pressed() -> void:
	if troop_stack.quantity <= 0:
		return
	EventBus.troop_selected.emit(troop_scene)


func _on_troop_placed(troop: Troop) -> void:
	if troop.stats.entity_name != troop_stack.stats.entity_name:
		return
	
	troop_stack.quantity -= 1
	troop_stack.quantity = clampi(troop_stack.quantity, 0, troop_stack.max_quantity)
	quantity.text = str(troop_stack.quantity)
