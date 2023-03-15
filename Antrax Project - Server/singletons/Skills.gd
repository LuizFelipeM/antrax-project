extends Node


enum TYPE { BASIC_ATTACK, SKILL }

signal attributes_reloaded()

onready var _skills: Dictionary = GDSheets.sheet("Skills")


func get_attributes(skill_name: String) -> Dictionary:
	if _skills.has(skill_name):
		return _skills[skill_name]
	return {}


func get_scene(skill_name: String) -> Resource:
	return load(str("res://src/Skills/", skill_name, "/", skill_name, ".tscn"))


func reload_attributes() -> void:
	_skills = GDSheets.sheet("Skills")
	emit_signal("attributes_reloaded")
