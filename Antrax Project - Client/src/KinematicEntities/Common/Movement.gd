extends CommonBasePlayer
class_name Movement


func update(position: Vector3) -> void:
	player.global_transform.origin = position
