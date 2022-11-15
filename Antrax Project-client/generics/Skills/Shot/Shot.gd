extends BaseSkill
class_name Shot


func _execute() -> void:
	_instance.transform = _caller._skin.cast_point.global_transform
	_instance.velocity = -_instance.transform.basis.z
