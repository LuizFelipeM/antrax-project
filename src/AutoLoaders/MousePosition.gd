extends Node

var _viewport: Viewport
var _camera: Camera
var _ray_length: = 100

var global_position: Vector3 setget , _get_global_position

func _ready() -> void:
    _viewport = get_viewport()
    _camera = _viewport.get_camera()

func _get_global_position() -> Vector3:
    var mouse_pos: = _viewport.get_mouse_position()
    var from: = _camera.project_ray_origin(mouse_pos)
    var to: = from + _camera.project_ray_normal(mouse_pos) * _ray_length

    var space_state: = _viewport.get_world().get_direct_space_state()
    var ray_intersection: = space_state.intersect_ray(from, to, [], 1)

    if ray_intersection.has("position"):
        return ray_intersection.position

    return Vector3()