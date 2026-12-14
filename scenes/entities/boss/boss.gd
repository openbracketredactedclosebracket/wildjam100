extends CSGBox3D

@export var health_component: HealthComponent
var entity_name: String

func _ready() -> void:
	health_component.health_changed.connect(_on_health_changed)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	rotate_y(delta * PI)	# i'm bored


func _on_health_changed(new_health: int) -> void:
	EventBus.boss_health_changed.emit(new_health)
