extends CharacterBody2D

var health: float = 100
var speed: float = 300
var direction: Vector2 = Vector2.UP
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
	updateDir()
	velocity = direction * speed
	move_and_slide()


func _on_detection_area_area_entered(area: Area2D) -> void:
	print("something touched my hands!")


func _on_detection_area_area_exited(area: Area2D) -> void:
	print("its no longer touching my hands!")


func _on_timer_timeout() -> void:
	self.global_position += Vector2(0, 100)
