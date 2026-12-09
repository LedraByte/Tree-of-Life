extends CharacterBody2D

var health: float = 100
var speed: float = 300
var direction: Vector2 = Vector2.UP
var state: states
enum states {
	MOVING,
	ATTACKING
}

var target: Node2D

func setTarget(target: Node2D) -> void:
	self.target = target

func updateDir() -> void:
	var distance: Vector2 = target.global_position - self.global_position
	direction = distance.normalized()

func _physics_process(delta: float) -> void:
	if state == states.MOVING:
		updateDir()
		velocity = direction * speed
		move_and_slide()


func _on_detection_area_area_entered(area: Area2D) -> void:
	state = states.ATTACKING


func _on_detection_area_area_exited(area: Area2D) -> void:
	state = states.MOVING
