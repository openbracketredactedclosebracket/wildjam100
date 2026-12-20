class_name MovementComponent
extends Node

@export var entity: BaseEntity
@export var navigation_agent_3d: NavigationAgent3D
@export var attack_component: AttackComponent

var active: bool

## Context for the movement strategy to determine what velocity to go in
var context: Dictionary

var movement_strategy: MovementStrategy

var target_entity: BaseEntity
var target_position: Vector3


func _ready() -> void:
	set_movement_strategy(IdleStrategy.new())


func _physics_process(delta: float) -> void:
	if not active: return
	
	if not entity or not movement_strategy:
		push_warning("Entity or movement strategy not set.")
		return
	
	setup_context()
	entity.velocity = movement_strategy.calculate_velocity(entity, delta, context)


func set_target_entity(target: BaseEntity) -> void:
	target_entity = target


func set_movement_strategy(strategy: MovementStrategy) -> void:
	movement_strategy = strategy.duplicate()


func setup_context() -> void:
	context["speed"] = entity.stats.movement_speed
	if navigation_agent_3d:
		context["nav_agent"] = navigation_agent_3d
	if is_instance_valid(target_entity):
		context["target"] = target_entity
	if target_position:
		context["target_position"] = target_position
	if attack_component:
		context["attack_range"] = attack_component.current_attack.attack_range


func set_active(p_active: bool) -> void:
	active = p_active


func chase() -> void:
	set_movement_strategy(ChaseStrategy.new())


func wander() -> void:
	set_movement_strategy(MoveToPointStrategy.new())
	target_position = entity.global_position + Vector3(randf_range(-5, 5), 0, randf_range(-5, 5))
