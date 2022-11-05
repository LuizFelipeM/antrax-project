extends Label


onready var timer: = $Timer


func _process(delta: float) -> void:
	var format_string: = "{minutes}:{seconds}"
	var minutes: = int(timer.time_left/60)
	var seconds: = int(fmod(timer.time_left, 60))
	set_text(format_string.format({ "minutes": minutes, "seconds": String(seconds).pad_zeros(2) }))
