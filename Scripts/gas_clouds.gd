extends Node2D

var dmg: float = 20
@onready var dmg_area := $GasDmgArea
var targets: Array[Node2D]
var attacked_targets: Array[Node2D]
@onready var anim := $Sprite2D

func atk() -> void:
	targets = dmg_area.get_overlapping_bodies()
	for target in targets:
		if target not in attacked_targets:
			target.take_dmg(dmg)
			attacked_targets.append(target)


func fizz_out() -> void:
	var tween = create_tween()
	tween.tween_property(self, "modulate:a", 0.0, 3)
	await tween.finished
	queue_free()


func _ready() -> void:
	anim.play("default")
	fizz_out()
func _physics_process(delta: float) -> void:
	atk()
