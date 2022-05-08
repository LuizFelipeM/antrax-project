extends Node
class_name MouseHelper


var _viewport: Viewport

var middle_screen_position: Vector2 setget , _get_middle_screen_position
var mouse_coordinates: Vector3 setget, _get_mouse_coordinates


func _init(viewport: Viewport):
	_viewport = viewport


func _get_middle_screen_position() -> Vector2:
	var middle = _viewport.size/2
	return middle


func _get_mouse_coordinates() -> Vector3:
	var camera: = _viewport.get_camera()
	var camera_position: = camera.global_transform.origin
	var camera_rotation: = camera.get_parent_spatial().rotation
	var mouse_cartesian_system: = _get_middle_screen_position()
	var mouse_position: = _viewport.get_mouse_position()
	var mouse_cartesian_position: = mouse_position - mouse_cartesian_system

	if camera_rotation.x != 0:
		mouse_cartesian_position.x *= sin(camera_rotation.x)
	
	if camera_rotation.z != 0:
		mouse_cartesian_position.y *= cos(camera_rotation.z)

	var mouse_flat_coordinates: = VectorHelper.vec2_to_vec3(mouse_cartesian_position)
	# Vector3(mouse_cartesian_position.x, 0, mouse_cartesian_position.y)

	var relative_to_camera: = mouse_flat_coordinates - camera_position
	relative_to_camera.y = 0
	
	return relative_to_camera
