class_name MovementStrategy
extends Resource


@warning_ignore("unused_parameter")
func calculate_velocity(delta: float, context: MovementContext) -> Vector3:
	push_warning("attempting movement on a base MovementStrategy")
	return Vector3.ZERO
