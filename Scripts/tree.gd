extends StaticBody2D

var health: float = 1000
var dmg: float = 20
var alive: bool = true
@onready var RangeArea = $RangeArea

enum states { PASSIVE, ATTACKING }
var state: states = states.PASSIVE
var state_lock: bool = false

var gas_ready: bool = true
@onready var gas_timer: Timer = $Attacks/GasTimer
var gas_scene: PackedScene = preload("res://Scenes/gas_clouds.tscn")
@onready var gas_parent := $Attacks/GasClouds
var gas_targets: Array[Node2D]

var targets: Array[Node2D]


func change_state_to(state: states) -> void:
	if not state_lock:
		self.state = state


func die() -> void:
	alive = false


func take_dmg(dmg: float) -> void:
	health = max(health - dmg, 0)
	if health == 0:
		die()


func spawn_gas() -> void:
	var gas_instance = gas_scene.instantiate() as Node2D
	gas_instance.position = Vector2(0, 35)
	gas_parent.add_child(gas_instance)


func gas_manager() -> void:
	if gas_timer.is_stopped() and state == states.ATTACKING:
		spawn_gas()
		gas_timer.start()
	elif not gas_timer.is_stopped() and state == states.PASSIVE:
		gas_timer.stop()


func _physics_process(_delta: float) -> void:
	Global.tree_life = health
	targets = RangeArea.get_overlapping_bodies()
	if targets.is_empty():
		change_state_to(states.PASSIVE)
	else:
		change_state_to(states.ATTACKING)
	gas_manager()


func _on_gas_timer_timeout() -> void:
	spawn_gas()
