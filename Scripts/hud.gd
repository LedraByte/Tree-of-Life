extends Control

var tree_life: float
@onready var health := $Health


func _process(delta: float) -> void:
	tree_life = Global.tree_life
	var txt = "Health: " + str(tree_life)
	health.text = txt
