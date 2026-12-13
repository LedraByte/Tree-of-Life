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
var plant_allowed: bool = false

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
	if Input.is_action_just_pressed("interact") and plant_allowed:
		if plantMode == plantModes.PLANT:
			currentState = playerState.PLANTING
			plantMode = plantModes.WATER
			stateLock = true
		elif plantMode == plantModes.WATER:
			# TODO: Update current state
			plantMode = plantModes.HARVEST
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
	elif currentState == playerState.PLANTING:
		anim.flip_h = false
		anim.play("plant")
		anim.offset = Vector2(0, 83)
		anim.scale = Vector2(0.7, 0.7)
		await anim.animation_finished
		stateLock = false
	elif currentState == playerState.WATERING:
		anim.flip_h = false
		anim.stop()
		anim.play("harvest")
		anim.offset = Vector2(0, 83)
		anim.scale = Vector2(0.7, 0.7)
		await anim.animation_finished
		stateLock = false
	elif currentState == playerState.HARVESTING:
		anim.flip_h = false
		anim.play("harvest")
		anim.offset = Vector2(0, 83)
		anim.scale = Vector2(0.7, 0.7)
		await anim.animation_finished
		stateLock = false

func _physics_process(delta: float) -> void:
	var direction := Input.get_vector("left", "right", "up", "down")
	updateFacing(direction)
	stateMachine(direction)
	animationHandler()
	if not stateLock:
		velocity = direction * speed
	else:
		velocity = Vector2.ZERO
	move_and_slide()


func _on_planting_zone_body_entered(body: Node2D) -> void:
	plant_allowed = true


func _on_planting_zone_body_exited(body: Node2D) -> void:
	plant_allowed = false
