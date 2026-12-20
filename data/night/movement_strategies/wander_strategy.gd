class_name WanderStrategy
extends MovementStrategy

@export var target_desired_distance: float = 1.0
@export var change_destination_time: float = 2.0

@export var wander_range: float = 10.0

var last_change_time: float
var time: float

func calculate_velocity(delta: float, context: MovementContext) -> Vector3:
	var nav_agent := context.nav_agent as NavigationAgent3D
	var speed: float = context.speed
	
	time += delta
	if time - last_change_time > change_destination_time:
		last_change_time = time
		nav_agent.target_position = context.entity.global_position + \
			Vector3(randf_range(-wander_range, wander_range), 0, randf_range(-wander_range, wander_range))
		nav_agent.target_desired_distance = target_desired_distance
	
	if not nav_agent.is_navigation_finished():
		var destination := nav_agent.get_next_path_position()
		var direction = context.entity.global_position.direction_to(destination)
		return Vector3(direction.x, 0, direction.z).normalized() * speed
	else:
		return lerp(context.entity.velocity, Vector3.ZERO, delta * 10)
