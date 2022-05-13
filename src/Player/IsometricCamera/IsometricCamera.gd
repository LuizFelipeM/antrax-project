tool
extends Spatial
class_name IsometricCamera
# Accessor class that gives the nodes in the scene access the player or some
# frequently used nodes in the scene itself.


signal aim_fired(target_position)

onready var camera: ClippedCamera = $ClippedCamera
onready var _position_start: Vector3 = translation

var player: KinematicBody
var zoom: = 0.5 setget set_zoom


func _ready() -> void:
	set_as_toplevel(true)
	yield(owner, "ready")
	player = owner


func _get_configuration_warning() -> String:
	return "Missing player node" if not player else ""


func set_zoom(value: float) -> void:
	zoom = clamp(value, 0.0, 1.0)
