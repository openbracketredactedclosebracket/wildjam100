class_name IdleStrategy
extends MovementStrategy

var strategy: Strategy = Strategy.IDLE

@warning_ignore("unused_parameter")
func calculate_velocity(entity: BaseEntity, delta: float, context: Dictionary = {}) -> Vector3:
	return Vector3.ZERO
