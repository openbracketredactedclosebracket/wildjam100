class_name MinigameObject
extends RigidBody2D

@onready var sprite: Sprite2D = $Sprite2D
@onready var physics_collision: CollisionShape2D = $PhysicsCollisionShape
@onready var area: Area2D = $Area2D

signal finished_dropping

var data : MinigameObjectData

func _ready() -> void:
	gravity_scale = 0.0
	lock_rotation = true
	freeze = true
	freeze_mode = RigidBody2D.FREEZE_MODE_KINEMATIC
	
	data = MinigameManager.datas.pick_random()
	_render()
	print("picked: " + data.object_name)
	print("progression stage: ", data.progression)

func drop():
	linear_velocity = Vector2.ZERO
	gravity_scale = 0.5
	lock_rotation = false
	freeze = false

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body == self || not (body is MinigameObject):
		return
	
	if body is MinigameObject:
		if body.data.progression != MinigameManager.maxProgression && body.data.progression == data.progression:
			body.queue_free()
			data = MinigameManager.datas[data.progression + 1]
			_render()

func _render():
	sprite.texture = data.image
