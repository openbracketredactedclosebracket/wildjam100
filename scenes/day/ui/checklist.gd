extends TextureRect

const OBJECT = preload("res://scenes/day/ui/checklist_item.tscn")

@onready var task_container: VBoxContainer = $TaskContainer
@onready var tutorial: Control = $"../Tutorial"
@onready var arrow: TextureRect = $"../Arrow"

var position_tween: Tween
var transparency_tween: Tween

var arrow_rotation_tween: Tween
var target_rotation: float

var is_hovering: bool:
	set(value):
		if is_hovering != value:
			_on_is_hovering_changed(value)
		is_hovering = value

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
	is_hovering = get_global_rect().has_point(get_global_mouse_position())

func _on_button_pressed() -> void:
	if position_tween:
		position_tween.kill()
	position_tween = create_tween().set_trans(Tween.TRANS_QUART)
	position_tween.tween_property(self, "position:x", 1227 if open else 596, 0.5)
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
	target_rotation += r
	if arrow_rotation_tween:
		arrow_rotation_tween.kill()
	arrow_rotation_tween = create_tween().set_trans(Tween.TRANS_QUINT)
	arrow_rotation_tween.tween_property(arrow, "rotation", target_rotation, 0.5)


func _on_is_hovering_changed(new_value: bool) -> void:
	if transparency_tween:
		transparency_tween.kill()
	transparency_tween = create_tween()
	transparency_tween.tween_property(self, "modulate:a", 0.5 if new_value else 1.0, 0.5)
