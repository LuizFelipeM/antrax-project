extends AbstractSkill


func _process_skill(skill_handler: Node) -> void:
	var skill_instance = skill.instance()
	player.get_parent().add_child(skill_instance)
	
	skill_instance.set_caller(skill_handler)
	skill_instance.global_transform.origin = Mouse.global_position
