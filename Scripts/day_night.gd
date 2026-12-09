extends CanvasModulate

var dayColor: Color = Color(1, 1, 1)
var nightColor: Color = Color(0.0, 0.347, 0.782, 1.0)
var day: bool = true
signal itsNight
signal itsDay


func set_day() -> void:
	day = true
	color = dayColor
	itsDay.emit()
	
func set_night() -> void:
	day = false
	color = nightColor
	itsNight.emit()

func toggle_time() -> void:
	if day:
		set_night()
	else:
		set_day()

func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("right"):
		toggle_time()
