extends Node2D

enum state {
	DAY,
	NIGHT,
	DEFEAT,
	VICTORY
}
var currentState: state = state.DAY

func startDay() -> void:
	if Input.is_action_just_pressed("endDay"):
		currentState = state.DAY

func startNight() -> void:
	if Input.is_action_just_pressed("endDay"):
		currentState = state.NIGHT

func _physics_process(delta: float) -> void:
	startDay()
	startNight()
