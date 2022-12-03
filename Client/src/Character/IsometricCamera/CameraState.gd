extends State
class_name CameraState
# Base type for the camera rig's state classes. Contains boilerplate code to
# get autocompletion and type hints.


var isometric_camera: IsometricCamera


func _ready() -> void:
	yield(owner, "ready")
	isometric_camera = owner
