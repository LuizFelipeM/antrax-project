extends BaseSkill
class_name Shot


func _execute(options: = {}) -> void:
	_instance.transform = _caller._skin.cast_point.global_transform
	_instance.velocity = -_instance.transform.basis.z


func _add_as_child() -> void:
	_caller.get_tree().get_root().add_child(_instance)
