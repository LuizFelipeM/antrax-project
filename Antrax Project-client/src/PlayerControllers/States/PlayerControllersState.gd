extends State
class_name PlayerControllersState
# Base type for the player's state classes. Contains boilerplate code to get
# autocompletion and type hints.


var player: PlayerControllers
var skin: PlayerSkin
var camera: IsometricCamera


func _ready() -> void:
	yield(owner, "ready")
	player = owner
	skin = owner._skin # Change to acess PlayerSkin through player variable
	camera = owner.camera
