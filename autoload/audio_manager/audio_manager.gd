extends Node

@onready var music_player: AudioStreamPlayer = $MusicPlayer

var reverb_tween: Tween


func play_music(file: String) -> void:
	if music_player.stream and music_player.stream.resource_path == file:
		return
	music_player.stream = load(file)
	music_player.play()


func set_music_reverb(enabled: bool) -> void:
	var music_idx := AudioServer.get_bus_index("Music")
	var reverb_effect := AudioServer.get_bus_effect(music_idx, 0) as AudioEffectReverb
	if reverb_tween:
		reverb_tween.kill()
	
	reverb_tween = create_tween()
	reverb_tween.tween_property(reverb_effect, "wet", 0.25 if enabled else 0.0, 0.5)
	if enabled:
		music_player.pitch_scale = 0.8
	else:
		music_player.pitch_scale = 1.0


func stop_music() -> void:
	music_player.stop()


func play_sfx(file: String) -> void:
	var sfx_player = AudioStreamPlayer.new()
	add_child(sfx_player)
	sfx_player.stream = load(file)
	sfx_player.play()
	await sfx_player.finished
	sfx_player.queue_free()
