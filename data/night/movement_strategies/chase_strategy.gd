class_name ChaseStrategy
extends MovementStrategy

@export var target_desired_distance: float = 5.0

func calculate_velocity(delta: float, context: MovementContext) -> Vector3:
	var target_entity := context.target_entity as BaseEntity
	var nav_agent := context.nav_agent as NavigationAgent3D
	var speed: float = context.speed
	target_desired_distance = context.attack_range
	
	if not target_entity or not nav_agent:
		return Vector3.ZERO
	
	nav_agent.target_position = target_entity.global_position
	nav_agent.target_desired_distance = target_desired_distance
	
	if not nav_agent.is_navigation_finished():
		var destination := nav_agent.get_next_path_position()
		var direction = context.entity.global_position.direction_to(destination)
		return Vector3(direction.x, 0, direction.z) * speed
	else:
		return lerp(context.entity.velocity, Vector3.ZERO, delta * 10)
