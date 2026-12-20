extends TextureRect

const OBJECT = preload("res://scenes/day/ui/checklist_item.tscn")

@onready var task_container: VBoxContainer = $TaskContainer
@onready var tutorial: Control = $"../Tutorial"
@onready var arrow: TextureRect = $"../Arrow"

var open : bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if not MinigameManager.seen_tutorial:
		tutorial.visible = true
	else:
		tutorial.visible = false
	
	MinigameManager.rotating.connect(_rotate_arrow)
	
	for i in range(3):
		_generate_tasks()
		
	MinigameManager.task_complete.connect(_generate_tasks)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func _on_button_pressed() -> void:
	if open:
		position.x = 1227
	else:
		position.x = 596
	open = !open

func _generate_tasks():
	var task = OBJECT.instantiate()
	task_container.add_child(task)
	task.set_troop_type(GameManager.TroopType.values().pick_random())
	task.change_troop_amount(randi_range(1, 3))


func _on_close_button_pressed() -> void:
	tutorial.visible = false
	MinigameManager.seen_tutorial = true

func _rotate_arrow(r : float):
	arrow.rotation += r
