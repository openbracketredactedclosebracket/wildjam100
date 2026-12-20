extends Node3D

var placing: bool = false
var troop_preview: Troop

var can_place: bool
var position_smoothing: float = 20.0


func _ready() -> void:
	EventBus.troop_selected.connect(_on_troop_selected)


func _physics_process(delta: float) -> void:
	if placing and troop_preview:
		var result: Dictionary = Util.check_raycast(get_viewport().get_mouse_position(), Util.ALL_LAYERS & ~1)
		if result.has("position"):
			print(result.collider.get_collision_layer())
			can_place = true
			troop_preview.global_position = \
				troop_preview.global_position.lerp(result.position, delta * position_smoothing)
		else:
			can_place = false


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
			if not is_instance_valid(troop_preview):
				return
			placing = false
			
			troop_preview.reparent(get_tree().current_scene)
			EventBus.troop_placed.emit(troop_preview)
			troop_preview = null


func _on_troop_selected(troop_scene: PackedScene) -> void:
	troop_preview = troop_scene.instantiate()
	add_child(troop_preview)
	var result: Dictionary = Util.check_raycast(get_viewport().get_mouse_position())
	if result.has("position"):
		troop_preview.global_position = result.position
	placing = true
