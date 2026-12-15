class_name TroopSelection
extends Button

@export var troop_name: Label
@export var quantity: Label
@export var troop_stack: TroopStack


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	EventBus.troop_placed.connect(_on_troop_placed)
	troop_stack = troop_stack.duplicate()
	
	troop_name.text = troop_stack.stats.troop_name
	quantity.text = str(troop_stack.quantity)


func _on_pressed() -> void:
	GameManager.troop_selection = self
	EventBus.troop_selected.emit()


func _on_troop_placed() -> void:
	if GameManager.troop_selection != self:
		return
	
	troop_stack.quantity -= 1
	troop_stack.quantity = clampi(troop_stack.quantity, 0, troop_stack.max_quantity)
	quantity.text = str(troop_stack.quantity)
	if troop_stack.quantity <= 0:
		queue_free()
