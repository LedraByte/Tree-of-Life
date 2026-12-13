extends CanvasLayer

@onready var victory = $Control/Victory
@onready var defeat = $Control/Defeat

func _ready() -> void:
	victory.visible = false
	defeat.visible = false

func show_victory() -> void:
	victory.visible = true

func show_defeat() -> void:
	defeat.visible = true

func _on_victory_restart_pressed() -> void:
	get_tree().reload_current_scene()

func _on_defeat_restart_pressed() -> void:
	get_tree().reload_current_scene()
