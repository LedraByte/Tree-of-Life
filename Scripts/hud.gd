
extends Control

@onready var health := $Health
@onready var xp_label := $XP
@onready var level_label := $Level

func _process(_delta: float) -> void:
	health.text = "Health: " + str(Global.tree_life)
	xp_label.text = "XP: " + str(Global.xp) + " / " + str(Global.level_req)
	level_label.text = "Tree Level: " + str(Global.tree_level)
