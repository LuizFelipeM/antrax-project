extends SkillState


var _skill_handler: SkillHandler


func enter(msg: = {}) -> void:
	_skill_handler = SkillHandler.new(
		state_machine.objects_states,
		player,
		_parent.skill,
		_parent.skill_scene,
		_parent.skill_type
	)
	rpc_id(player.id, "get_transforms") # Change in the future to use only server properties


remote func transforms_callback(transform: Transform, global_transform: Transform, mouse_coordinates: Vector3) -> void:
	var dto: = ExecuteSkillDto.new(transform, global_transform, mouse_coordinates)
	var skill_name: = _skill_handler.execute(dto)
	rpc(
		"cast_skill",
		_parent.skill.id,
		skill_name,
		_skill_handler.skill_scene.global_transform,
		_skill_handler.skill_scene.transform
	)
	state_machine.transition_to("Idle")
