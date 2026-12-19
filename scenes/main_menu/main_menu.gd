extends Control

const MAIN = "uid://c5guxclukn7v6"

@onready var preview_container: SubViewportContainer = $PreviewContainer

var target_offset: Vector2
var position_smoothing: float = 5.0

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


func _process(delta: float) -> void:
	preview_container.offset_transform_position = \
		preview_container.offset_transform_position.lerp(target_offset, delta * position_smoothing)


func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		target_offset += event.relative * 0.2
		target_offset = target_offset.clamp(Vector2(-36, -36), Vector2(36, 36))
