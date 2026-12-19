extends Control

const MAIN = "uid://c5guxclukn7v6"


func _ready() -> void:
	SceneLoader.load_scene(MAIN, true)
	AudioManager.play_music("uid://cwhce5bt1tv7n")


func _on_play_button_pressed() -> void:
	var status = SceneLoader.get_status()
	if status != ResourceLoader.THREAD_LOAD_LOADED:
		# Resource is not loaded, so show the loading screen
		SceneLoader.change_scene_to_loading_screen()
	else:
		# Resource is loaded, so switch to the loaded scene
		SceneLoader.change_scene_to_resource()


func _on_quit_button_pressed() -> void:
	get_tree().quit()
