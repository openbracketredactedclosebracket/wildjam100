extends Control

const MAIN = "uid://c5guxclukn7v6"
const MINIGAME_MAIN = "uid://ppp804ddksqm"

@export var guidelines: Control

var preview_target_offset: Vector2
var position_smoothing: float = 5.0

var page_index: int = 0:
	set(value):
		page_index = value
		_on_page_index_changed()
var page_offset: Vector2 = Vector2(-720 * tan(deg_to_rad(10)), 720)

var page_tween: Tween

@onready var ui: Control = $UI
@onready var preview_container: SubViewportContainer = $PreviewContainer

func _ready() -> void:
	guidelines.hide()
	SceneLoader.load_scene(MINIGAME_MAIN, true)
	AudioManager.play_music("uid://cwhce5bt1tv7n")
	AudioManager.set_music_reverb(false)


func _on_play_button_pressed() -> void:
	var status = SceneLoader.get_status()
	if status != ResourceLoader.THREAD_LOAD_LOADED:
		# Resource is not loaded, so show the loading screen
		SceneLoader.change_scene_to_loading_screen()
	else:
		# Resource is loaded, so switch to the loaded scene
		SceneLoader.change_scene_to_resource()


func _on_options_button_pressed() -> void:
	page_index = 1


func _on_quit_button_pressed() -> void:
	get_tree().quit()


func _process(delta: float) -> void:
	preview_container.offset_transform_position = \
		preview_container.offset_transform_position.lerp(
			preview_target_offset, delta * position_smoothing)


func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		preview_target_offset += event.relative * 0.2
		preview_target_offset = preview_target_offset.clamp(
			Vector2(-36, -36), Vector2(36, 36))


func _on_back_to_menu_button_pressed() -> void:
	page_index = 0


func _on_page_index_changed() -> void:
	if page_tween:
		page_tween.kill()
	page_tween = create_tween().set_trans(Tween.TRANS_QUAD)
	page_tween.tween_property(ui, "position", -page_index * page_offset, 0.5)
