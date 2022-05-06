extends CameraState
# Parent state for all camera based states for the Camera. Handles input based on
# the mouse or the gamepad. The camera's movement depends on the active child state.
# Holds shared logic between all states that move or rotate the camera.

const ZOOM_STEP: = 0.1

const ANGLE_X_MIN: = -PI/4
const ANGLE_X_MAX: = PI/3

export var is_y_inverted: = false

export var fov_default: = 75.0
export var fov_margin: = 10.0
export var fov_multiplier = 0.1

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


func camera_mouse_spring(delta: float) -> Vector3:
	var mouse_camera_position: Vector3 = vec2_to_vec3(apply_sensitivity(delta, sensitivity_mouse), 1, 0)
	var marged_fov = fov_default - fov_margin
	
	var x_marged_fov = marged_fov * fov_multiplier/2
	var z_marged_fov = marged_fov * fov_multiplier
	
	mouse_camera_position.x = clamp(mouse_camera_position.x, -x_marged_fov, x_marged_fov)
	mouse_camera_position.z = clamp(mouse_camera_position.z, -z_marged_fov, z_marged_fov)
	
	var player_camera_position = isometric_camera.player.global_transform.origin + isometric_camera._position_start
	return player_camera_position + mouse_camera_position

# Refactoration for lambda function like:
# func apply_sensitivity(delta: float) -> (sensitivity: Vector2) -> Vector2
# needed in Godot 4.0
func apply_sensitivity(delta: float, sensitivity: Vector2) -> Vector2:
	return _input_relative * sensitivity * delta

func mouse_rotate(delta: float) -> void:
	var look_direction: = get_look_direction()
	var move_direction: = get_move_direction()

	if _input_relative.length() > 0:
		update_rotation(apply_sensitivity(delta, sensitivity_mouse))
		_input_relative = Vector2.ZERO
	elif look_direction.length() > 0:
		update_rotation(apply_sensitivity(delta, sensitivity_gamepad))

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


func unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("zoom_in"):
		isometric_camera.zoom += ZOOM_STEP
	elif event.is_action_pressed("zoom_out"):
		isometric_camera.zoom -= ZOOM_STEP
	elif event is InputEventMouseMotion and Input.get_mouse_mode() == Input.MOUSE_MODE_CAPTURED:
		_input_relative += event.get_relative()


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

func vec2_to_vec3(vec: Vector2, axis: int, value) -> Vector3:
	var array
	if is_y_inverted:
		array = [vec.x, vec.y * -1]
	else:
		array = [vec.y, vec.x * -1]
	array.insert(axis, value)
	return Vector3(array[0], array[1], array[2])

func vec3_to_vec2(vec: Vector3, axis: int) -> Vector2:
	var array = [vec.x, vec.y, vec.z]
	array.remove(axis)
	return Vector2(array[0], array[1])
