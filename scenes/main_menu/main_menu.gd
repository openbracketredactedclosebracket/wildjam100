extends Control

const MAIN = "uid://c5guxclukn7v6"


func _ready() -> void:
	AudioManager.play_music("uid://cwhce5bt1tv7n")


func _on_play_button_pressed() -> void:
	get_tree().change_scene_to_file(MAIN)


func _on_quit_button_pressed() -> void:
	get_tree().quit()
