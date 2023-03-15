extends SkillState


var _skill_handler: SkillHandler


func enter(msg: = {}) -> void:
	_skill_handler = SkillHandler.new(
		state_machine.objects_states,
		player,
		_parent.skill_scene,
		_parent.skill_attributes,
		_parent.skill_type
	)
	rpc_id(player.id, "get_transforms") # Change in the future to use only server properties


remote func transforms_callback(transform: Transform, global_transform: Transform) -> void:
	var command: = ExecuteSkillCommand.new(transform, global_transform)
	var skill_name: = _skill_handler.execute(command)
	rpc("cast_skill", _parent.skill_attributes.Name, skill_name, transform)
	state_machine.transition_to("Idle")
