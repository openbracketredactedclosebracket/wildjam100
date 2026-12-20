extends Node2D

@export var datas : Array[MinigameObjectData]
@onready var maxProgression = datas.size() - 1
var gravity_dir: Vector2 = Vector2.DOWN

var current_objects : Array[MinigameObject]
signal current_objects_changed
signal rotating(degrees: float)

@warning_ignore_start("unused_signal")
signal task_complete(texture: Texture2D)

var seen_tutorial = false

func add_to_objects(object : MinigameObject):
	current_objects.append(object)
	current_objects_changed.emit()

func remove_object(object : MinigameObject):
	current_objects.erase(object)
	current_objects_changed.emit()

func all_objects_stop_moving() -> bool:
	for object in current_objects:
		if is_instance_valid(object) and object.linear_velocity.length() >= 25.0:
			return false
	return true

func rotate_gravity(r : float):
	gravity_dir = gravity_dir.rotated(r).round()
	PhysicsServer2D.area_set_param(get_world_2d().space, PhysicsServer2D.AREA_PARAM_GRAVITY_VECTOR,
	gravity_dir
	)
	
	rotating.emit(r)
	
	for object in current_objects:
		if is_instance_valid(object):
			object.sleeping = false
	
