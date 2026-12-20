class_name MoveToPointStrategy
extends MovementStrategy

var strategy: Strategy = Strategy.MOVE_TO_POINT


func calculate_velocity(entity: BaseEntity, delta: float, context: Dictionary = {}) -> Vector3:
	var target_position: Vector3 = context.get("target_position")
	var nav_agent: NavigationAgent3D = context.get("nav_agent")
	var speed: float = context.get("speed")

	if target_position == Vector3.INF:
		return Vector3.ZERO
	
	nav_agent.target_position = target_position
	nav_agent.target_desired_distance = 0.5
	
	if not nav_agent.is_navigation_finished():
		var destination := nav_agent.get_next_path_position()
		var direction = entity.global_position.direction_to(destination)
		return Vector3(direction.x, 0, direction.z) * speed
	else:
		return lerp(entity.velocity, Vector3.ZERO, delta * 10)
