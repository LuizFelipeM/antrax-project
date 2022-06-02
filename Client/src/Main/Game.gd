extends Node


func _ready() -> void:
#	toggle_fullscreen()
	pass


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("toggle_fullscreen"):
		toggle_fullscreen()


func toggle_fullscreen() -> void:
	OS.window_fullscreen = not OS.window_fullscreen
	get_tree().set_input_as_handled()
