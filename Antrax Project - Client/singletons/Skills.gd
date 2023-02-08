extends Node


onready var _skills: Dictionary = GDSheets.sheet("Skills")


func get_scene(skill_name: String) -> Resource:
	var path: String = _skills[skill_name].Path
	return load(path)


func has_indicator(skill_name: String) -> bool:
	return (
		has(skill_name) and
		_skills[skill_name].has("Indicator") and
		!str(_skills[skill_name].Indicator).empty()
	)


func get_indicator(skill_name: String) -> Resource:
	var path: String = _skills[skill_name].Indicator
	return load(path)


func has(skill_name: String) -> bool:
	return _skills.has(skill_name)
