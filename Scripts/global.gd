extends Node

var planting_mode
var plant_legal: bool = true
var farming: bool = false

var tree_life: float
var xp: float = 0
var tree_level: int
var level_req: int = 20
var day_count: int = 1

func _process(delta: float) -> void:
	if xp >= level_req:
		xp -= level_req
		tree_level += 1
