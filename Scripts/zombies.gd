extends Node2D

@onready var tree: Node2D = $"../Tree"

var zombie_scene := preload("res://Scenes/zombie.tscn")

func _ready() -> void:
	for child in get_children():
		child.set_target(tree)
