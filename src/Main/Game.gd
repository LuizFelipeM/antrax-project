extends Node


const MOUSE_MODE = Input.MOUSE_MODE_CAPTURED


func _ready() -> void:
#	toggle_fullscreen()
	set_mouse_mode()


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("toggle_fullscreen"):
		toggle_fullscreen()
		
	if event.is_action_pressed("click"):
		set_mouse_mode()
	if event.is_action_pressed("toggle_mouse_captured"):
		toggle_mouse_mode()
		get_tree().set_input_as_handled()


func set_mouse_mode() -> void:
	if Input.get_mouse_mode() != MOUSE_MODE:
		Input.set_mouse_mode(MOUSE_MODE)

func toggle_mouse_mode() -> void:
	if Input.get_mouse_mode() == MOUSE_MODE:
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	else:
		Input.set_mouse_mode(MOUSE_MODE)

func toggle_fullscreen() -> void:
	OS.window_fullscreen = not OS.window_fullscreen
	get_tree().set_input_as_handled()
