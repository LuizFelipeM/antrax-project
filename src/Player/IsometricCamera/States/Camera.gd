extends CameraState
# Parent state for all camera based states for the Camera. Handles input based on
# the mouse or the gamepad. The camera's movement depends on the active child state.
# Holds shared logic between all states that move or rotate the camera.

const ZOOM_STEP: = 0.1

export var is_y_inverted: = false

export var sensitivity_camera: = 0.8
export var sensitivity_gamepad: = Vector2(2.5, 2.5)
export var sensitivity_mouse: = Vector2(0.1, 0.1)

export var max_camera_distance: = Vector2.ZERO
export var gap_between_player_camera: = 2.5

var _max_position: int
var _input_relative: = Vector2.ZERO
var _is_aiming: = false


func physics_process(delta: float) -> void:
	isometric_camera.transform = isometric_camera.transform\
		.interpolate_with(
			Transform(isometric_camera.global_transform.basis, camera_mouse_spring(delta)),
			sensitivity_camera
		)


func unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("zoom_in"):
		isometric_camera.zoom += ZOOM_STEP
	elif event.is_action_pressed("zoom_out"):
		isometric_camera.zoom -= ZOOM_STEP
	elif event is InputEventMouseMotion and Input.get_mouse_mode() != Input.MOUSE_MODE_VISIBLE:
		_input_relative += event.relative


func camera_mouse_spring(delta: float) -> Vector3:
	var player_camera_gap: = Vector3(gap_between_player_camera, 0, 0)
	var camera_position: = isometric_camera.player.global_transform.origin + player_camera_gap
	
	# Precisa ser ajustado para que a camera semifixa funcione corretamente
	camera_position = (camera_position + Mouse.global_position) / 2
	camera_position.y = isometric_camera.global_transform.origin.y

	var gap: = VectorHelper.vec2_to_vec3(max_camera_distance)
	var max_value: = isometric_camera.player.global_transform.origin + gap + player_camera_gap
	var min_value: = isometric_camera.player.global_transform.origin - gap

	if Input.is_action_pressed("print_btn"):
		print('Mouse.global_position = ', Mouse.global_position)
		print('max_value = ', max_value)
		print('min_value = ', min_value)
		print('camera_position 1 = ', camera_position)

	camera_position.x = clamp(camera_position.x, min_value.x, max_value.x)
	camera_position.z = clamp(camera_position.z, min_value.z, max_value.z)

	if Input.is_action_pressed("print_btn"):
		print('camera_position 2 = ', camera_position)

	return camera_position


func _apply_camera_rotation(vector: Vector3) -> Vector3:
	var new_vector: = vector
	var camera_rotation: = isometric_camera.rotation

	if camera_rotation.x != 0:
		new_vector.x *= sin(camera_rotation.x)
	if camera_rotation.z != 0:
		new_vector.z *= cos(camera_rotation.z)

	return new_vector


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


func _get_max_camera_position() -> Vector3:
	var viewport: = isometric_camera.get_viewport()
	var ray_length: = 100
	# var viewport_min_position: = Vector2(0, 0)
	var viewport_max_position: = viewport.size
	var from: = isometric_camera.camera.project_ray_origin(viewport_max_position) # isometric_camera.camera == get_viewport().get_camera()
	var to: = from + isometric_camera.camera.project_ray_normal(viewport_max_position) * ray_length

	var space_state: = viewport.get_world().get_direct_space_state()
	var ray_intersection: = space_state.intersect_ray(from, to, [], 1)
	return ray_intersection.position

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


