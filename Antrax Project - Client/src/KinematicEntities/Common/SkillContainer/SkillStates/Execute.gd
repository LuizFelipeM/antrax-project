extends Node


onready var skill_container: = owner


sync func cast_skill(skill_type: String, skill_name: String, origin_transform: Transform) -> void:
	if Skills.has(skill_type):
		var instance: Spatial = Skills.get_scene(skill_type).instance()
		var execute_skill_command: = ExecuteSkillCommand.new(skill_name, origin_transform, skill_container.player)
		instance.execute(execute_skill_command)
		skill_container.player._skills.add_child(instance)


sync func get_transforms() -> void:
	rpc_id(
		NetworkedMultiplayerENet.TARGET_PEER_SERVER,
		"transforms_callback",
		skill_container.player.skin.cast_point.transform,
		skill_container.player.skin.cast_point.global_transform
	)
