class_name MovementComponent
extends Node

@export var entity: BaseEntity
@export var navigation_agent_3d: NavigationAgent3D

var active: bool

var movement_strategy: MovementStrategy = IdleStrategy.new()
var context: Dictionary

var target_entity: CharacterBody3D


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
	if navigation_agent_3d:
		context["nav_agent"] = navigation_agent_3d
	if target_entity:
		context["target"] = target_entity


func set_active(p_active: bool) -> void:
	active = p_active
