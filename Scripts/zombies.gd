extends Node2D

@onready var tree: Node2D = $"../Tree"
@onready var day_night = $"../CanvasModulate"

var zombie_scene: PackedScene = preload("res://Scenes/zombie.tscn")
var night_number: int = 0
var zombie_count: int = 5

func _ready() -> void:
	day_night.itsNight.connect(spawn_wave)

	for child in get_children():
		if child is CharacterBody2D:
			child.set_target(tree)


func spawn_wave() -> void:
	night_number += 1
	zombie_count += 3

	var spawn_points = [
		$Spawn1,
		$Spawn2,
		$Spawn3,
		$Spawn4
	]

	for i in range(zombie_count):
		var zombie = zombie_scene.instantiate()
		add_child(zombie)
		zombie.global_position = spawn_points[i % spawn_points.size()].global_position
		zombie.set_target(tree)
