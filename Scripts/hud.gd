
extends CanvasLayer

@onready var health := $Health
@onready var xp := $XP
@onready var level := $Level

func _process(_delta: float) -> void:
	health.text = "Health: " + str(Global.tree_life)
	xp.text = "XP: " + str(Global.xp) + " / " + str(Global.level_req)
	level.text = "Tree Level: " + str(Global.tree_level)
