extends Node


signal attributes_reloaded()

onready var _skills: Dictionary = GDSheets.sheet("Skills")


func get_skill(skill_id: String) -> Skill:
	if not _skills.has(skill_id): return null
	return Skill.new(skill_id, _skills[skill_id])


func get_scene(skill_name: String) -> Resource:
	return load(str("res://src/Skills/", skill_name, "/", skill_name, ".tscn"))


func reload_attributes() -> void:
	_skills = GDSheets.sheet("Skills")
	emit_signal("attributes_reloaded")
