extends CameraState
# Parent state for all camera based states for the Camera. Handles input based on
# the mouse or the gamepad. The camera's movement depends on the active child state.
# Holds shared logic between all states that move or rotate the camera.

const ZOOM_STEP: = 0.1

const ANGLE_X_MIN: = -PI/4
const ANGLE_X_MAX: = PI/3

export var is_y_inverted: = false
export var deadzone := PI/10

export var sensitivity_gamepad: = Vector2(2.5, 2.5)
export var sensitivity_mouse: = Vector2(0.1, 0.1)

var _input_relative: = Vector2.ZERO
var _is_aiming: = false

func process(delta: float) -> void:
	isometric_camera.global_transform.origin = camera_mouse_spring(delta)
	
#	Commented for disable camera rotations and make it fixed
#	isometric_camera.global_transform.origin = isometric_camera.player.global_transform.origin + isometric_camera._position_start
#	mouse_rotate(delta)
#	towards_camera_rotate(delta)


func unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("zoom_in"):
		isometric_camera.zoom += ZOOM_STEP
	elif event.is_action_pressed("zoom_out"):
		isometric_camera.zoom -= ZOOM_STEP
	elif event is InputEventMouseMotion and Input.get_mouse_mode() != Input.MOUSE_MODE_VISIBLE:
		_input_relative += event.relative


func camera_mouse_spring(delta: float) -> Vector3:
	var mouse_helper: = MouseHelper.new(isometric_camera.get_viewport())
	var viewport_offset: = VectorHelper.vec2_to_vec3(mouse_helper.middle_screen_position.relative)
	
	var max_camera_position: = isometric_camera._position_start + viewport_offset
	var min_camera_position: = isometric_camera._position_start - viewport_offset

	if Input.is_action_pressed("print_btn"):
		print('viewport_offset = ', viewport_offset)
		# print('camera_offset = ', max_camera_position)

	var mouse_camera_position: Vector3 = VectorHelper\
	.vec2_to_vec3(_get_sensitivity_input(delta), Vector3.AXIS_Y, not is_y_inverted)
	
	mouse_camera_position.z *= -1
	
	var player_camera_position: = isometric_camera.player.global_transform.origin + isometric_camera._position_start + mouse_camera_position
	
	player_camera_position.x = clamp(player_camera_position.x, min_camera_position.x, max_camera_position.x)
	player_camera_position.y = clamp(player_camera_position.y, min_camera_position.y, max_camera_position.y)
	player_camera_position.z = clamp(player_camera_position.z, min_camera_position.z, max_camera_position.z)

	return player_camera_position


func _get_sensitivity_input(delta: float) -> Vector2:
	return _apply_sensitivity(
		delta,
		sensitivity_gamepad if get_look_direction().length() > 0 else sensitivity_mouse
	)


# Refactoration for lambda function like:
# func apply_sensitivity(delta: float) -> (sensitivity: Vector2) -> Vector2
# needed in Godot 4.0
func _apply_sensitivity(delta: float, sensitivity: Vector2) -> Vector2:
	return _input_relative * sensitivity * delta


# Remove in the future
func mouse_rotate(delta: float) -> void:
	var look_direction: = get_look_direction()
	var move_direction: = get_move_direction()

	if _input_relative.length() > 0:
		update_rotation(_apply_sensitivity(delta, sensitivity_mouse))
		_input_relative = Vector2.ZERO
	elif look_direction.length() > 0:
		update_rotation(_apply_sensitivity(delta, sensitivity_gamepad))

func towards_camera_rotate(delta: float) -> void:
	var move_direction: = get_move_direction()
	var is_moving_towards_camera: bool = (
		move_direction.x >= -deadzone and move_direction.x <= deadzone
	)
	if not (is_moving_towards_camera or _is_aiming):
		auto_rotate(move_direction, delta)
	isometric_camera.rotation.y = wrapf(isometric_camera.rotation.y, -PI, PI)


func auto_rotate(move_direction: Vector3, delta: float) -> void:
	var offset: float = isometric_camera.player.rotation.y - isometric_camera.rotation.y
	var target_angle: float = (
		isometric_camera.player.rotation.y - 2 * PI if offset > PI
		else isometric_camera.player.rotation.y + 2 * PI if offset < -PI
		else isometric_camera.player.rotation.y
	)
	isometric_camera.rotation.y = lerp(isometric_camera.rotation.y, target_angle, delta)


func update_rotation(offset: Vector2) -> void:
	isometric_camera.rotation.y -= offset.x
	isometric_camera.rotation.x += offset.y * -1.0 if is_y_inverted else offset.y
	isometric_camera.rotation.x = clamp(isometric_camera.rotation.x, ANGLE_X_MIN, ANGLE_X_MAX)
	isometric_camera.rotation.z = 0


# Returns the direction of the camera movement from the player
static func get_look_direction() -> Vector2:
	return Vector2(
			Input.get_action_strength("look_right") - Input.get_action_strength("look_left"),
			Input.get_action_strength("look_up") - Input.get_action_strength("look_down")
		).normalized()


# Returns the move direction of the character controlled by the player
static func get_move_direction() -> Vector3:
	return Vector3(
		Input.get_action_strength("move_right") - Input.get_action_strength("move_left"),
		0,
		Input.get_action_strength("move_back") - Input.get_action_strength("move_front")
	)


