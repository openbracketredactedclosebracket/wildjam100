extends Node

@export var datas : Array[MinigameObjectData]
@onready var maxProgression = datas.size() - 1

var current_objects : Array[MinigameObject]

func add_to_objects(object : MinigameObject):
	current_objects.append(object)

func remove_object(object : MinigameObject):
	current_objects.erase(object)

func all_objects_stop_moving() -> bool:
	for object in current_objects:
		if is_instance_valid(object) and object.linear_velocity.length() >= 5.0:
			return false
	return true
