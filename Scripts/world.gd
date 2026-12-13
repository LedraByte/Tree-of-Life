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
var bodies_in_plantzone: Array[Node2D]



func farming() -> void:
	if farm_state == farm_states.PLANTING and not bodies_in_plantzone.is_empty() and Input.is_action_just_pressed("interact"):
		crops_watered.visible = false
		crops.visible = true
		farm_state = farm_states.WATERING
	elif farm_state == farm_states.WATERING and not bodies_in_plantzone.is_empty() and Input.is_action_just_pressed("interact"):
		crops_watered.visible = true
		crops.visible = false
		farm_state = farm_states.HARVESTING
	elif farm_state == farm_states.HARVESTING and not bodies_in_plantzone.is_empty() and Input.is_action_just_pressed("interact"):
		crops_watered.visible = false
		crops.visible = false
		farm_state = farm_states.PLANTING


func startDay() -> void:
	if Input.is_action_just_pressed("endDay"):
		currentState = state.DAY


func startNight() -> void:
	pass


func _physics_process(delta: float) -> void:
	startDay()
	startNight()
	farming()


func _on_planting_zone_body_entered(body: Node2D) -> void:
	bodies_in_plantzone.append(body)


func _on_planting_zone_body_exited(body: Node2D) -> void:
	bodies_in_plantzone.clear()
