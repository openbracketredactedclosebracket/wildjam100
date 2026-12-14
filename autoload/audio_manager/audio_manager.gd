extends Node

@onready var music_player: AudioStreamPlayer = $MusicPlayer
@onready var sfx_player: AudioStreamPlayer = $SFXPlayer


func play_music(file: String) -> void:
	music_player.stream = load(file)
	music_player.play()


func stop_music() -> void:
	music_player.stop()
