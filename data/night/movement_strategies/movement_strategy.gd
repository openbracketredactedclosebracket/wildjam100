class_name MovementStrategy
extends Resource


enum Strategy {
	IDLE,
	CHASE,
	MOVE_TO_POINT,
}


## Function for calculating velocity.
##
## [b]Context is a dictionary for additional info which can contain:[/b][br]
## [param target]: Target that an entity may be tracking.[br]
## [param nav_agent]: A [NavigationAgent3D] that is attached to an entity.[br]
## [param speed]: How fast an entity can walk.
## [param target_position]: Target position that an entity may be tracking.[br]
@warning_ignore("unused_parameter")
func calculate_velocity(entity: BaseEntity, delta: float, context: Dictionary = {}) -> Vector3:
	return Vector3.ZERO
