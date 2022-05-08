tool
extends Node2D


const MOUSE_MODE = Input.MOUSE_MODE_CONFINED

export var custom_cursor_size: = Vector2(32, 32)
export(String, FILE, "*.png") var custom_cursor_image
onready var custom_cursor_streamtex: StreamTexture = load(custom_cursor_image)

var custom_cursor: = ImageTexture.new()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	set_custom_cursor()
	set_mouse_mode()
	reset_mouse_position()


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("click"):
		set_mouse_mode()
	if event.is_action_pressed("toggle_mouse_captured"):
		toggle_mouse_mode()
		get_tree().set_input_as_handled()


func reset_mouse_position() -> void:
	var viewport = get_viewport()
	var reset_coordinates: = MouseHelper.new(viewport).middle_screen_position.absolute
	viewport.warp_mouse(reset_coordinates)


func set_custom_cursor() -> void:
	var crosshair: Image = custom_cursor_streamtex.get_data()
	
	crosshair.resize(custom_cursor_size.x, custom_cursor_size.y)
	custom_cursor.create_from_image(crosshair)
	
	Input.set_custom_mouse_cursor(custom_cursor, 0, custom_cursor_size/2)

func set_mouse_mode() -> void:
	if Input.get_mouse_mode() != MOUSE_MODE:
		Input.set_mouse_mode(MOUSE_MODE)

func toggle_mouse_mode() -> void:
	if Input.get_mouse_mode() == MOUSE_MODE:
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	else:
		Input.set_mouse_mode(MOUSE_MODE)
