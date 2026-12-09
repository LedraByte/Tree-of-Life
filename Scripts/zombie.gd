extends CharacterBody2D

var health: float = 100
var speed: float = 300
var direction: Vector2 = Vector2.UP
var state: states
var can_attack: bool = true
var dmg: float = 100
@onready var cooldown: Timer = $Cooldown
enum states {
	MOVING,
	ATTACKING
}
var target: Node2D


func die() -> void:
	queue_free()


func take_dmg(dmg: float) -> void:
	health = max(health - dmg, 0)
	if health == 0:
		die()


func set_target(target: Node2D) -> void:
	self.target = target


func update_dir() -> void:
	if target != null:
		var distance: Vector2 = target.global_position - self.global_position
		direction = distance.normalized()
	else:
		direction = Vector2.ZERO


func _physics_process(delta: float) -> void:
	if state == states.MOVING:
		update_dir()
		velocity = direction * speed
		move_and_slide()
	elif state == states.ATTACKING:
		if can_attack and target != null:
			target.take_dmg(dmg)
			can_attack = false
			cooldown.start()


func _on_detection_area_area_entered(area: Area2D) -> void:
	set_target(area.get_parent())
	state = states.ATTACKING


func _on_detection_area_area_exited(area: Area2D) -> void:
	state = states.MOVING


func _on_cooldown_timeout() -> void:
	can_attack = true
