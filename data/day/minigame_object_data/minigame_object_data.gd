class_name MinigameObjectData
extends Resource

@export var object_name : String
@export var image : Texture2D
@export var progression : int
@export var physics_radius : int
@export var physics_height : int
var area_radius : int:
	get:
		return physics_radius + 16

var area_height : int:
	get:
		return physics_height + 25
