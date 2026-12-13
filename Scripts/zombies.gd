extends Node2D

@onready var tree: Node2D = $"../Tree"
var zombie_scene: PackedScene = preload("res://Scenes/zombie.tscn")


func _ready() -> void:
	var zombie_instance = zombie_scene.instantiate()
	add_child(zombie_instance)
	zombie_instance.set_target(tree)
