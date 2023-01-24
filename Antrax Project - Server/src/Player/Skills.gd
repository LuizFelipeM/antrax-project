extends Node


onready var player: KinematicBody = owner


remote func cast(action: String, cast_point: Transform) -> void:
	var character_skills: = Skills.get_skills(player.character)
	var skill: = Skills.get(character_skills[action])
	if character_skills.has(action):
		var instance: Spatial = skill.scene
		instance.execute(
			str(skill.attributes.Name, "_", player.name, "_", instance.get_instance_id()),
			cast_point,
			player
		)
		cast_skill(skill.attributes.Name, instance)


func cast_skill(skill_type: String, skill_instance: Node) -> void:
	rpc("cast_skill", skill_type, skill_instance.name, skill_instance.transform)
	add_child(skill_instance)
