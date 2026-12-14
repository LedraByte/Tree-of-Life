extends CharacterBody2D

var health: float = 100
var speed: float = 150
var direction: Vector2 = Vector2.UP
var can_attack: bool = true
var dmg: float = 50
@onready var cooldown: Timer = $Cooldown
@onready var self_destruct: Timer = $SelfDestruct
var self_destruct_initiated: bool = false
enum states {
	MOVING,
	ATTACKING,
	GAMEOVER
}
var state: states = states.MOVING
var state_lock: bool = false
var target: Node2D
var atk_target: Node2D
@onready var zombie := $Sprite2D


func die() -> void:
	queue_free()


func take_dmg(dmg: float) -> void:
	health = max(health - dmg, 0)
	if health <= 0:
		die()
		print("Zombie ded")


func set_target(target: Node2D) -> void:
	self.target = target


func set_atk_target(target: Node2D) -> void:
	self.atk_target = target


func update_dir() -> void:
	if target != null:
		var distance: Vector2 = target.global_position - self.global_position
		direction = distance.normalized()
	else:
		direction = Vector2.ZERO


func _ready() -> void:
	zombie.play("default")


func _physics_process(_delta: float) -> void:
	if state == states.MOVING:
		update_dir()
		velocity = direction * speed
		move_and_slide()
	elif state == states.ATTACKING:
		if can_attack and atk_target != null:
			if atk_target.alive:
				atk_target.take_dmg(dmg)
				can_attack = false
				cooldown.start()
			else:
				atk_target = null
				target = null
				state = states.GAMEOVER
				state_lock = true
				if not self_destruct_initiated:
					self_destruct.start()
					self_destruct_initiated = true


func _on_detection_area_area_entered(area: Area2D) -> void:
	set_atk_target(area.get_parent())
	if not state_lock:
		state = states.ATTACKING


func _on_detection_area_area_exited(_area: Area2D) -> void:
	atk_target = null
	if not state_lock:
		state = states.MOVING


func _on_cooldown_timeout() -> void:
	can_attack = true


func _on_self_destruct_timeout() -> void:
	queue_free()
