extends Node3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	AudioManager.play_music("uid://bq1vkf3svcsqf")
	AudioManager.set_music_reverb(true)
