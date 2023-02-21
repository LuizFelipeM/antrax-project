extends CommonBasePlayer
class_name Movement


func update(origin: Vector3) -> void:
	player.global_transform.origin = origin
