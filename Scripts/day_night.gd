extends CanvasModulate

var dayColor: Color = Color(1, 1, 1)
var nightColor: Color = Color(0.022, 0.114, 0.267, 1.0)
var day: bool = true
signal itsNight
signal itsDay


func set_day() -> void:
	day = true
	
	var tween = create_tween()
	tween.tween_property(self, "color", dayColor, 2)
	await tween.finished
	Global.day_count += 1
	itsDay.emit()


func set_night() -> void:
	day = false
	
	var tween = create_tween()
	tween.tween_property(self, "color", nightColor, 2)
	await tween.finished
	itsNight.emit()


func toggle_time() -> void:
	if day:
		set_night()
	else:
		set_day()


func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("endDay"):
		toggle_time()
