extends Popup


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ToggleStore"):
		if visible:
			hide()
		else:
			popup()
