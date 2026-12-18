class_name MovementComponent
extends Node

@export var entity: BaseEntity
@export var attack_component: AttackComponent
@export var navigation_agent_3d: NavigationAgent3D

var active: bool

var movement_strategy: MovementStrategy
var context: Dictionary

var target_entity: CharacterBody3D


func _ready() -> void:
	set_movement_strategy((entity.stats as EntityStats).movement_strategies[0])


func _physics_process(delta: float) -> void:
	if not active: return
	
	if not entity or not movement_strategy:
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
	if attack_component and attack_component.current_attack:
		context["attack_range"] = attack_component.current_attack.attack_range


func set_active(p_active: bool) -> void:
	active = p_active
