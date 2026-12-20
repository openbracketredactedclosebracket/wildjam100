extends Node

var troop_selection: TroopSelection
var selected_troop: Troop

var troop_count: Dictionary[PackedScene, int]


enum TroopType {
	CROSSBOW,
	HEAVY_SWORD,
	FLAG,
	KNIVES,
	TORCH,
}

const CROSSBOW_TROOP = preload("uid://co3efonjlil8y")
const FLAG_TROOP = preload("uid://b4dwejjovic40")
const HEAVY_SWORD_TROOP = preload("uid://ct06a4kv1oyl5")
const KNIVES_TROOP = preload("uid://dnn326nan25ul")
const TORCH_TROOP = preload("uid://44jx7vgfqgbx")

var troops_scenes: Dictionary[TroopType, PackedScene] = {
	TroopType.CROSSBOW: CROSSBOW_TROOP,
	TroopType.HEAVY_SWORD: HEAVY_SWORD_TROOP,
	TroopType.FLAG: FLAG_TROOP,
	TroopType.KNIVES: KNIVES_TROOP,
	TroopType.TORCH: TORCH_TROOP,
}

func add_troop_to_revolution(troop_type: TroopType) -> void:
	if troops_scenes[troop_type] not in troop_count.keys():
		troop_count[troops_scenes.get(troop_type)] = 0
	troop_count[troops_scenes.get(troop_type)] += 1


func remove_troop_from_revolution(troop_type: TroopType) -> void:
	if troops_scenes[troop_type] not in troop_count.keys():
		return
	troop_count[troops_scenes.get(troop_type)] -= 1
	if troop_count[troops_scenes.get(troop_type)] <= 0:
		troop_count.erase(troops_scenes.get(troop_type))
