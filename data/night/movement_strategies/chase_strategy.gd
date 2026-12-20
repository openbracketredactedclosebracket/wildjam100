class_name ChaseStrategy
extends MovementStrategy

@export var target_desired_distance: float = 5.0

var strategy: Strategy = Strategy.CHASE

func calculate_velocity(entity: BaseEntity, delta: float, context: Dictionary = {}) -> Vector3:
	var target_entity: BaseEntity = context.get("target")
	var nav_agent: NavigationAgent3D = context.get("nav_agent")
	var speed: float = context.get("speed")
	target_desired_distance = context.get("attack_range", target_desired_distance)
	
	if not target_entity:
		return Vector3.ZERO
	
	nav_agent.target_position = target_entity.global_position
	nav_agent.target_desired_distance = target_desired_distance
	
	if not nav_agent.is_navigation_finished():
		var destination := nav_agent.get_next_path_position()
		var direction = entity.global_position.direction_to(destination)
		return Vector3(direction.x, 0, direction.z) * speed
	else:
		return lerp(entity.velocity, Vector3.ZERO, delta * 10)
