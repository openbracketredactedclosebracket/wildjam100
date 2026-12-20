class_name MovementComponent
extends Node

@export var entity: BaseEntity
@export var navigation_agent_3d: NavigationAgent3D
@export var attack_component: AttackComponent
@export var initial_strategy: MovementStrategy

var active: bool

## Context for the movement strategy to determine what velocity to go in
var context := MovementContext.new()

var movement_strategy: MovementStrategy


func _ready() -> void:
	if entity:
		context.entity = entity
	if navigation_agent_3d:
		context.nav_agent = navigation_agent_3d
	if initial_strategy:
		set_movement_strategy(initial_strategy)
	else:
		set_movement_strategy(IdleStrategy.new())


func _physics_process(delta: float) -> void:
	if not active or not entity or not movement_strategy:
		return
	
	_update_context()
	entity.velocity = movement_strategy.calculate_velocity(delta, context)


func set_target_entity(target: BaseEntity) -> void:
	context.target_entity = target


func set_target_position(pos: Vector3) -> void:
	context.target_position = pos


func set_movement_strategy(strategy: MovementStrategy) -> void:
	if not strategy:
		return
	movement_strategy = strategy.duplicate()


func _update_context() -> void:
	if entity.stats:
		context.speed = entity.stats.movement_speed
	
	if not is_instance_valid(context.target_entity):
		context.target_entity = null
	
	if attack_component and attack_component.current_attack:
		context.attack_range = attack_component.current_attack.attack_range
	else:
		context.attack_range = 0.0


func set_active(p_active: bool) -> void:
	active = p_active
	if not active and is_instance_valid(entity):
		entity.velocity = Vector3.ZERO
