extends BaseDamageSkill


#func ready() -> void:
#	pass


func enter(msg := {}) -> void:
	var skill_instance = body.instance()
	
	skill_instance.set_caller(skill_handler)
#	cast_point.add_child(skill_instance)
	player.add_child(skill_instance)


func unhandled_input(event: InputEvent) -> void:
	print("lmb pressed")
	_parent.unhandled_input(event)


func on_cooldown_timeout() -> void:
	pass


func on_charges_cooldown_timeout() -> void:
	pass


func on_between_charges_cooldown_timeout() -> void:
	pass


func on_self_destruct_timer_timeout() -> void:
	pass
