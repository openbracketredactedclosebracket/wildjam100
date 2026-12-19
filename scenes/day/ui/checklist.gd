extends Panel

const OBJECT = preload("res://scenes/day/ui/checklist_item.tscn")
@export var troops : Array[Texture2D]

@onready var task_container: VBoxContainer = $TaskContainer

var open : bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for i in range(3):
		_generate_tasks()
		
	MinigameManager.task_complete.connect(_generate_tasks)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func _on_button_pressed() -> void:
	if open:
		position.x = 1280
	else:
		position.x = 600
	open = !open

func _generate_tasks():
	var task = OBJECT.instantiate()
	task_container.add_child(task)
	task.change_troop_img(troops.pick_random())
	task.change_troop_amount(randi_range(1, 3))
