extends Node


onready var skill_container: = owner


sync func cast_skill(skill_type: String, skill_name: String, global_transform: Transform, transform: Transform) -> void:
	if Skills.has(skill_type):
		var instance: Spatial = Skills.get_scene(skill_type).instance()
		var execute_skill_command: = ExecuteSkillCommand.new(
			skill_name,
			global_transform,
			transform,
			skill_container.player
		)
		instance.name = skill_name
		skill_container.player._skills.add_child(instance)
		instance.execute(execute_skill_command)


sync func get_transforms() -> void:
	var mouse_coordinates: = Mouse.get_global_position()
	mouse_coordinates.y = skill_container.player.global_transform.origin.y
	rpc_id(
		NetworkedMultiplayerENet.TARGET_PEER_SERVER,
		"transforms_callback",
		skill_container.player.skin.cast_point.transform,
		skill_container.player.skin.cast_point.global_transform,
		mouse_coordinates
	)
