class_name MinigameObject
extends RigidBody2D

@export var audio_stream_player_2d: AudioStreamPlayer2D

@onready var sprite: Sprite2D = $Sprite2D
@onready var physics_collision: CollisionShape2D = $PhysicsCollisionShape
@onready var area: Area2D = $Area2D
@onready var area_collision: CollisionShape2D = $Area2D/CollisionShape2D

var data : MinigameObjectData
var dropping = false
var is_merging = false

func _ready() -> void:
	gravity_scale = 0.0
	lock_rotation = true
	freeze = true
	dropping = false
	freeze_mode = RigidBody2D.FREEZE_MODE_KINEMATIC
	
	set_collision_layer_value(1, false)
	set_collision_mask_value(1, false)
	area.monitoring = false
	area.monitorable = false
	
	data = MinigameManager.datas[randi_range(0, 1)]
	_render()

func drop():
	linear_velocity = Vector2.ZERO
	gravity_scale = 0.5
	lock_rotation = false
	freeze = false
	dropping = true
	
	set_collision_layer_value(1, true)
	set_collision_mask_value(1, true)
	area.monitoring = true
	area.monitorable = true
	
func _on_area_2d_body_entered(body: Node2D) -> void:
	audio_stream_player_2d.play()
	_try_merge(body)

func _try_merge(body):
	if body == self or not (body is MinigameObject):
		return
	
	if is_merging:
		return
	
	if body.data.progression != MinigameManager.maxProgression && body.data.progression == data.progression:
		body.is_merging = true
		AudioManager.play_sfx("uid://c1bsqo73513rd")
		
		data = MinigameManager.datas[data.progression + 1]
		
		MinigameManager.remove_object(body)
		body.queue_free()
		
		call_deferred("_render")

func _render():
	sprite.texture = data.image
	rotation_degrees = randi_range(0, 360)
	
	var shape = physics_collision.shape as CapsuleShape2D
	if shape:
		shape.radius = data.physics_radius
		shape.height = data.physics_height
	
	shape = area_collision.shape as CapsuleShape2D
	if shape:
		shape.radius = data.area_radius
		shape.height = data.area_height	
	
	is_merging = false
	
	if area.monitoring == false: 
		return
	
	for body in area.get_overlapping_bodies():
		if body != self and body is MinigameObject and not body.is_queued_for_deletion():
			if body.data.progression == data.progression:
				call_deferred("_try_merge", body)
				break
	
