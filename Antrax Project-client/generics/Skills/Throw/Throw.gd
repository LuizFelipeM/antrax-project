extends BaseSkill
class_name Throw


func _execute(options: = {}) -> void:
	_instance.transform = _caller._skin.cast_point.global_transform
	_instance.velocity = -_instance.transform.basis.z
	_instance.initialize(options.objective_areas, true)
	NodeHelper.safe_queue_free(options.bomb)


func _add_as_child() -> void:
	_caller.get_tree().get_root().add_child(_instance)
