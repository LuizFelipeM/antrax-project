extends State
class_name PlayerState
# Base type for the player's state classes. Contains boilerplate code to get
# autocompletion and type hints.


var player: Player
var skin: Mannequiny
var camera: IsometricCamera


func _ready() -> void:
	yield(owner, "ready")
	player = owner
	skin = owner.skin
	camera = owner.camera
