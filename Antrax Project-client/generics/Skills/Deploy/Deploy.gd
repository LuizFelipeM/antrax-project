extends BaseSkill
class_name Deploy


func _add_as_child() -> void:
	_caller.add_child(_instance)
