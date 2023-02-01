extends Node
class_name Execute


onready var player: = owner


sync func cast_skill(skill_type: String, skill_name: String, origin: Transform) -> void:
	if Skills.has(skill_type):
		var instance: Spatial = Skills.get_scene(skill_type).instance()
		instance.execute(skill_name, origin)
		player.skills.add_child(instance)
