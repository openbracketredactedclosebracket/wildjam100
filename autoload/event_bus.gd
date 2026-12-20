extends Node

@warning_ignore_start("unused_signal")

signal boss_visible

signal boss_added
signal boss_health_changed(new_health: int)
signal boss_died

signal troop_selected(troop_scene: PackedScene)
signal troop_placed(troop: Troop)

signal stats_hide_requested
signal stats_show_requested

signal minigame_over
