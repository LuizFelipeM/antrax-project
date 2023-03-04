extends Spatial


onready var label: = $Label
onready var player: KinematicEntity = get_parent()


func _ready() -> void:
	set_as_toplevel(true)
#	indicator.transform.origin.x += 1.5


func _process(delta: float) -> void:
	global_transform.origin = Vector3(
		1.5,
		player.global_transform.origin.y,
		player.global_transform.origin.z
	)
