extends AbstractSkill


func _process_skill(skill_handler: Node) -> void:
	var skill_instance = skill.instance()
	player.get_parent().add_child(skill_instance)
	
	skill_instance.set_caller(skill_handler)
	skill_instance.transform = cast_point.global_transform
	skill_instance.velocity = -skill_instance.transform.basis.z
