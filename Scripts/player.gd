extends CharacterBody2D

var speed: float = 300
enum playerState {
	IDLE,
	RUNNING,
	PLANTING,
	WATERING,
	HARVESTING
}
enum plantModes {
	PLANT,
	WATER,
	HARVEST
}
var plantMode = plantModes.PLANT
var currentState: playerState = playerState.IDLE
var stateLock: bool = false
var currentFacing: Vector2 = Vector2.DOWN
@onready var anim := $AnimatedSprite2D
var plant_state


func update_plant_state() -> void:
	plant_state = Global.planting_mode
	if plant_state == "planting":
		plantMode = plantModes.PLANT
	elif plant_state == "watering":
		plantMode = plantModes.WATER
	elif plant_state == "harvesting":
		plantMode = plantModes.HARVEST


func updateFacing(dir: Vector2) -> void:
	if dir.y > 0:
		currentFacing = Vector2.DOWN
	elif dir.y < 0:
		currentFacing = Vector2.UP
	elif dir.x > 0:
		currentFacing = Vector2.RIGHT
	elif dir.x < 0:
		currentFacing = Vector2.LEFT

func stateMachine(direction: Vector2) -> void:
	if direction == Vector2.ZERO and not stateLock:
		currentState = playerState.IDLE
	elif not stateLock:
		currentState = playerState.RUNNING
	if Global.farming and Global.plant_legal:
		if plantMode == plantModes.PLANT:
			currentState = playerState.PLANTING
			stateLock = true
		elif plantMode == plantModes.WATER:
			currentState = playerState.WATERING
			stateLock = true
		elif plantMode == plantModes.HARVEST:
			currentState = playerState.HARVESTING
			stateLock = true

func animationHandler() -> void:
	anim.flip_h = false
	anim.offset.x = 0
	anim.offset.y = 0
	if currentState == playerState.IDLE and not stateLock:
		anim.flip_h = false
		anim.play("idle")
		anim.offset = Vector2(34, 24)
		anim.scale = Vector2(0.95, 0.95)
	elif currentState == playerState.RUNNING and not stateLock:
		match currentFacing:
			Vector2.DOWN:
				anim.flip_h = false
				anim.play("south_walk")
				anim.offset = Vector2.ZERO
				anim.scale = Vector2.ONE
			Vector2.RIGHT:
				anim.flip_h = false
				anim.play("east_walk")
				anim.offset = Vector2(0, 40)
				anim.scale = Vector2(0.47, 0.47)
			Vector2.LEFT:
				anim.flip_h = true
				anim.play("east_walk")
				anim.offset = Vector2(0, 40)
				anim.scale = Vector2(0.47, 0.47)
			Vector2.UP:
				anim.flip_h = false
				anim.play("north_walk")
				anim.offset = Vector2(0, 20)
				anim.scale = Vector2(0.48, 0.48)
	elif Global.farming and plantMode == plantModes.PLANT and not stateLock:
		anim.flip_h = false
		anim.play("plant")
		anim.offset = Vector2(0, 83)
		anim.scale = Vector2(0.7, 0.7)
		await anim.animation_finished
		stateLock = false
		Global.farming = false
		plantMode = plantModes.WATER
		Global.planting_mode = "watering"
	elif Global.farming and plantMode == plantModes.HARVEST and not stateLock:
		anim.flip_h = false
		anim.stop()
		anim.play("harvest")
		anim.offset = Vector2(0, 83)
		anim.scale = Vector2(0.7, 0.7)
		await anim.animation_finished
		stateLock = false
		Global.farming = false
		plantMode = plantModes.PLANT
		Global.planting_mode = "planting"
	elif Global.farming and plantMode == plantModes.WATER and not stateLock:
		anim.flip_h = false
		anim.play("harvest")
		anim.offset = Vector2(0, 83)
		anim.scale = Vector2(0.7, 0.7)
		await anim.animation_finished
		stateLock = false
		Global.farming = false
		plantMode = plantModes.HARVEST
		Global.planting_mode = "harvesting"

func _physics_process(delta: float) -> void:
	var direction := Input.get_vector("left", "right", "up", "down")
	updateFacing(direction)
	update_plant_state()
	stateMachine(direction)
	animationHandler()
	if not stateLock:
		velocity = direction * speed
	else:
		velocity = Vector2.ZERO
	move_and_slide()
