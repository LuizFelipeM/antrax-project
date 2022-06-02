extends AbstractSkill


func _process_skill(skill_handler: Node) -> void:
	var skill_instance = skill.instance()
	
	skill_instance.set_caller(skill_handler)
	cast_point.add_child(skill_instance)
