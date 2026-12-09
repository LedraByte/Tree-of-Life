extends CharacterBody2D

var speed: float = 300
enum playerState {
	IDLE,
	RUNNING,
}
var currentState: playerState = playerState.IDLE
var currentFacing: Vector2 = Vector2.DOWN
@onready var anim := $AnimatedSprite2D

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
	if direction == Vector2.ZERO:
		currentState = playerState.IDLE
	else:
		currentState = playerState.RUNNING

func animationHandler() -> void:
	anim.flip_h = false
	anim.offset.x = 0
	anim.offset.y = 0
	if currentState == playerState.IDLE:
		anim.play("idle")
	elif currentState == playerState.RUNNING:
		match currentFacing:
			Vector2.DOWN:
				anim.play("south_walk")
				anim.offset.x = -70
			Vector2.RIGHT:
				anim.play("east_walk")
			Vector2.LEFT:
				anim.flip_h = true
				anim.play("east_walk")
			Vector2.UP:
				pass

func _physics_process(delta: float) -> void:
	var direction := Input.get_vector("left", "right", "up", "down")
	updateFacing(direction)
	stateMachine(direction)
	animationHandler()
	velocity = direction * speed
	move_and_slide()
