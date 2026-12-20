class_name Task
extends Control

const OBJECT = preload("res://scenes/day/ui/checklist_item_item.tscn")

var troop_type: GameManager.TroopType


@onready var h_box_container_2: HBoxContainer = $HBoxContainer2
@onready var texture_rect: TextureRect = $HBoxContainer/TroopType/TextureRect
@onready var label: Label = $HBoxContainer/Label

var required_datas: Array[MinigameObjectData] = []
var is_completed: bool = false

func _ready() -> void:
	MinigameManager.current_objects_changed.connect(check_completion)
	
	var item_size = randi_range(1, 3)
	
	for i in item_size:
		var chosen_data = MinigameManager.datas.pick_random()
		required_datas.append(chosen_data)
		
		var item = OBJECT.instantiate()
		item.texture = chosen_data.image
		h_box_container_2.add_child(item)
	
	check_completion()

func check_completion() -> bool:
	if is_completed:
		return true
	
	var needed: Dictionary = {}
	for data in required_datas:
		needed[data] = needed.get(data, 0) + 1
	
	var avaiable: Dictionary = {}
	for obj in MinigameManager.current_objects:
		if is_instance_valid(obj):
			avaiable[obj.data] = avaiable.get(obj.data, 0) + 1
			
	for data in needed:
		if avaiable.get(data, 0) < needed[data]:
			return false
	
	is_completed = true
	_on_task_completed()
	return true

func _on_task_completed():
	MinigameManager.task_complete.emit(texture_rect.texture)
	GameManager.add_troop_to_revolution(troop_type)
	print("task completed")
	queue_free()

func set_troop_type(p_troop_type: GameManager.TroopType) -> void:
	troop_type = p_troop_type
	texture_rect.texture = \
		(GameManager.troops_scenes.get(troop_type).instantiate() as Troop).get_stats().troop_texture


func change_troop_amount(num : int):
	label.text = "x" + str(num)
