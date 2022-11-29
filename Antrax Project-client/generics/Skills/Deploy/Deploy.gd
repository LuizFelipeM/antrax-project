extends BaseSkill
class_name Deploy


func _execute(options: = {}) -> void:
	_instance.transform = _caller.global_transform
	_caller.skill_manager.handler.unregister("throw")
	_caller.skill_manager.handler.unregister("deploy")
	NodeHelper.safe_queue_free(options.bomb)


func _add_as_child() -> void:
	_caller.get_tree().get_root() .add_child(_instance)
