extends SkillState


func get_scene() -> Resource:
	return Skills.get_scene(state_machine.player_skills[name])


func get_attributes() -> Dictionary:
	return Skills.get_attributes(state_machine.player_skills[name])


func enter(msg: = {}) -> void:
	state_machine.transition_to(str(name, "/Cast"), msg)
