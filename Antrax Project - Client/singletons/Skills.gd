extends Node


onready var _skills: Dictionary = GDSheets.sheet("Skills")


func get_scene(skill_name: String) -> Resource:
	var path: String = _skills[skill_name].Path
	return load(path)


func get_indicator(skill_name: String) -> Resource:
	var path: String = _skills[skill_name].Indicator
	return load(path)


func has(skill_name: String) -> bool:
	return _skills.has(skill_name)
