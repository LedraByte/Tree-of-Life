extends StaticBody2D

var health: float = 1000
var dmg: float = 20
var alive: bool = true



func die() -> void:
	alive = false


func take_dmg(dmg: float) -> void:
	health = max(health - dmg, 0)
	if health == 0:
		die()


func _physics_process(delta: float) -> void:
	print(health)
