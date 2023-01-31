extends Spatial


onready var player: KinematicBody = owner
onready var player_skills: = Skills.get_skills(player.character)

var _cast_skill: Spatial


remote func cast(action: String, transform: Transform, global_transform: Transform) -> void:
	var character_skills: = Skills.get_skills(player.character)
	
	if _cast_skill == null and character_skills.has(action):
		cast_skill(action, character_skills)
	elif action == "cancel":
		cancel_skill()


remote func cancel() -> void:
	pass

func cast_skill(action: String, character_skills: Dictionary) -> void:
	var skill: = Skills.get(character_skills[action])
	_cast_skill = skill.scene
	_cast_skill.execute(
		str(skill.attributes.Name, "_", player.name, "_", _cast_skill.get_instance_id()),
		{ transform = transform, global_transform = global_transform },
		player
	)
	_cast_skill.connect("cast_started", self, "_on_cast_started")
	_cast_skill.connect("cast_ended", self, "_on_cast_ended", [skill.attributes.Name])
	add_child(_cast_skill)


func cancel_skill() -> void:
	_cast_skill.cancel()
	rpc("cancel_skill")


func _on_cast_started(cast_time: float) -> void:
	rpc("cast_started", cast_time)


func _on_cast_ended(skill_type: String) -> void:
	_cast_skill = null
	rpc("cast_skill", skill_type, _cast_skill.name, _cast_skill.transform)
