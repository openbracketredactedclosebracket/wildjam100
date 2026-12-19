extends Label

@onready var timer: Timer = $Timer
@export var time : int

var game_in_progress = false

func _ready() -> void:
	#start_timer()
	text = str(int(time))
	pass
	
func start_timer():
	timer.wait_time = time
	timer.one_shot = true
	game_in_progress = true
	timer.start()

func _process(delta: float) -> void:
	if game_in_progress: 
		text = str(int(timer.time_left))
	


func _on_timer_timeout() -> void:
	EventBus.minigame_over.emit()
