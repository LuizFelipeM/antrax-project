extends BaseSkill
class_name Defuse


func _execute(options: = {}) -> void:
	NodeHelper.safe_queue_free(options.bomb)


func _add_as_child() -> void:
	_caller.add_child(_instance)
