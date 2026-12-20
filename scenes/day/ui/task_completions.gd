extends VBoxContainer

const TASK_COMPLETED = preload("uid://drg5t1f6c8y0q")

func _ready() -> void:
	MinigameManager.task_complete.connect(_on_task_complete)


func _on_task_complete(texture: Texture2D) -> void:
	var completion := TASK_COMPLETED.instantiate()
	add_child(completion)
	completion.set_texture(texture)
