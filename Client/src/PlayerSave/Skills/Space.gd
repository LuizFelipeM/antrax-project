extends AbstractSkill


func _process_skill(skill_handler: Node) -> void:
	player.skin.transition_to(player.skin.States.DASH)
	
