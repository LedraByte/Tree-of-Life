extends CharacterBody2D

var health: float = 100
var speed: float = 300
var direction: Vector2 = Vector2.UP
enum states {
	NAVIGATING,
	ATTACKING,
	HIT,
	DYING
}

func die() -> void:
	queue_free()

func takeDmg(dmg: float) -> void:
	if dmg <= health:
		health -= dmg
	else:
		health = 0
		queue_free()

func _physics_process(delta: float) -> void:
	velocity = direction * speed
	
	move_and_slide()
