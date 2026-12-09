extends CharacterBody2D

@onready var sprt = $"."
@onready var asp = $AnimatedSprite2D

func _ready() -> void:
	var tween = create_tween()
	for sprite in get_children():
		tween.tween_property(sprite, "position", Vector2(0, 0), 1.0)
