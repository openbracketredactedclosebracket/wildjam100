extends Control

enum ClockTime {
	DAY,
	NIGHT,
}

signal clock_finished

@export var time: ClockTime
@export var clock_time: float = 10.0

@onready var animation_player: AnimationPlayer = $AnimationPlayer

func _ready() -> void:
	animation_player.speed_scale = 10.0 / clock_time
	match time:
		ClockTime.DAY:
			animation_player.play("daytime_clock")
			SceneLoader.load_scene("uid://c5guxclukn7v6", true)
		ClockTime.NIGHT:
			animation_player.play("nighttime_clock")
			SceneLoader.load_scene("uid://ppp804ddksqm")


func _on_animation_player_animation_finished(_anim_name: StringName) -> void:
	if time == ClockTime.NIGHT:
		clock_finished.emit()
		return
	var status = SceneLoader.get_status()
	if status != ResourceLoader.THREAD_LOAD_LOADED:
		# Resource is not loaded, so show the loading screen
		SceneLoader.change_scene_to_loading_screen()
	else:
		# Resource is loaded, so switch to the loaded scene
		SceneLoader.change_scene_to_resource()
