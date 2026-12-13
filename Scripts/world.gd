extends Node2D

enum state {
	DAY,
	NIGHT,
	DEFEAT,
	VICTORY
}
var currentState: state = state.DAY

enum farm_states {
	PLANTING,
	WATERING,
	HARVESTING
}
var farm_state = farm_states.PLANTING
@onready var player_node := $Player
@onready var crops_zone := $World/Crops/PlantingZone
@onready var crops_watered := $World/Crops/CropsWatered
@onready var crops := $World/Crops/CropsUnwatered
@onready var timer := $World/Crops/Timer
@onready var tree := $Tree
@onready var hud := $Player/Camera2D/Control
var plant_legal: bool = true
var bodies_in_plantzone: Array[Node2D]
var crop_planted: bool = false
var crop_grown: bool = false




func farming() -> void:
	if currentState == state.VICTORY or currentState == state.DEFEAT:
		return
	
	if not bodies_in_plantzone.is_empty() and Input.is_action_just_pressed("interact") and Global.plant_legal:
		if not crop_planted:
			crop_planted = true
			crop_grown = false
			crops.visible = true
			crops_watered.visible = false
			Global.planting_mode = "watering"
			Global.plant_legal = false
			timer.start()

		elif crop_grown:
			crop_planted = false
			crop_grown = false
			crops.visible = false
			crops_watered.visible = false
			Global.planting_mode = "planting"
			Global.xp += 1
			Global.plant_legal = false
			timer.start()

			if Global.xp >= Global.level_req:
				Global.xp = 0
				Global.tree_level += 1

				if Global.tree_level >= 11:
					currentState = state.VICTORY
					print("VICTORY")


func startDay() -> void:
	if Input.is_action_just_pressed("endDay"):
		currentState = state.DAY


func startNight() -> void:
	pass


func _physics_process(delta: float) -> void:
	startDay()
	startNight()
	farming()
	if not tree.alive and currentState != state.DEFEAT:
		currentState = state.DEFEAT
		print("DEFEAT")


func _on_planting_zone_body_entered(body: Node2D) -> void:
	bodies_in_plantzone.append(body)


func _on_planting_zone_body_exited(body: Node2D) -> void:
	bodies_in_plantzone.clear()


func _on_timer_timeout() -> void:
	Global.plant_legal = true


func _on_canvas_modulate_its_day() -> void:
	if crop_planted:
		crop_grown = true
		crops.visible = false
		crops_watered.visible = true
		Global.planting_mode = "harvesting"
