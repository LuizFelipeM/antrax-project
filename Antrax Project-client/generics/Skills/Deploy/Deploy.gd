extends BaseSkill
class_name Deploy


func _execute(options: = {}) -> void:
	var caller_transform: = _caller.global_transform
	caller_transform.origin.y = 0
	
	_instance.transform = caller_transform
	_caller.skill_manager.handler.unregister("throw")
	_caller.skill_manager.handler.unregister("deploy_defuse")
	NodeHelper.safe_queue_free(options.bomb)


func _add_as_child() -> void:
	_caller.get_tree().get_root() .add_child(_instance)
