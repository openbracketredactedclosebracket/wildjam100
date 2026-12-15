class_name Boss
extends CSGBox3D

@export var health_component: HealthComponent
var entity_name: String
@export var stats: BossStats


func _enter_tree() -> void:
	GameManager.target_enemy = self


func _ready() -> void:
	health_component.health_changed.connect(_on_health_changed)
	health_component.died.connect(_on_died)
	
	# Fix later, this will do for now
	await get_tree().physics_frame
	EventBus.boss_added.emit()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	rotate_y(delta * PI)	# i'm bored


func _on_health_changed(new_health: int) -> void:
	EventBus.boss_health_changed.emit(new_health)


func _on_died() -> void:
	EventBus.boss_died.emit()


func get_current_health() -> int:
	return health_component.current_health
