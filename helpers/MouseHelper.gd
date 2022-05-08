extends Node
class_name MouseHelper


var _viewport: Viewport

var middle_screen_position: MiddleScreenPositionDto setget , _get_middle_screen_position
var mouse_coordinates: Vector3 setget, _get_mouse_coordinates


func _init(viewport: Viewport):
	_viewport = viewport


func _get_middle_screen_position() -> MiddleScreenPositionDto:
	return MiddleScreenPositionDto.new(
		_get_middle_screen_position_absolute(),
		_get_middle_screen_position_relative()
	)


func _get_middle_screen_position_absolute() -> Vector2:
	return _viewport.size/2


func _get_middle_screen_position_relative() -> Vector2:
	return _apply_camera_rotation(_get_middle_screen_position_absolute())


func _get_mouse_coordinates() -> Vector3:
	var camera: = _viewport.get_camera()
	var camera_position: = camera.global_transform.origin
	var mouse_cartesian_system: = _get_middle_screen_position_absolute()
	var mouse_position: = _viewport.get_mouse_position()
	var mouse_cartesian_position: = _apply_camera_rotation(mouse_position - mouse_cartesian_system)

	var mouse_flat_coordinates: = VectorHelper.vec2_to_vec3(mouse_cartesian_position)
	# Vector3(mouse_cartesian_position.x, 0, mouse_cartesian_position.y)

	var relative_to_camera: = mouse_flat_coordinates - camera_position
	relative_to_camera.y = 0
	
	return relative_to_camera


func _apply_camera_rotation(vector: Vector2) -> Vector2:
	var new_vector: = vector
	var camera_rotation: = _viewport.get_camera().get_parent_spatial().rotation

	if camera_rotation.x != 0:
		new_vector.x *= sin(camera_rotation.x)	
	if camera_rotation.z != 0:
		new_vector.y *= cos(camera_rotation.z)

	return new_vector
