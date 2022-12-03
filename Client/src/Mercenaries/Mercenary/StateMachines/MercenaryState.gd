extends State
class_name MercenaryState


var player: Mercenary
var skin_mesh: SkinMesh
var camera: IsometricCamera


func _ready() -> void:
	yield(owner, "ready")
	player = owner
	skin_mesh = owner.skin_mesh
	camera = owner.camera
