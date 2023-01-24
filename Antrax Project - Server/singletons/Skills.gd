extends Node


onready var _character_skills: Dictionary = _get_characters_sheet()
onready var _skills: Dictionary = _get_skills_sheet()


func _get_skills_sheet() -> Dictionary:
	return GDSheets.sheet("Skills")


func _get_characters_sheet() -> Dictionary:
	return GDSheets.sheet("Characters")


func get_skills(character: String) -> Dictionary:
	return _character_skills[character]


func get(skill_name: String) -> Dictionary:
	return {
		scene = get_scene(skill_name),
		attributes = get_attributes(skill_name)
	}


func get_attributes(skill_name: String) -> Dictionary:
	return _skills[skill_name]


func get_scene(skill_name: String) -> PackedScene:
	return load(str("res://src/Skills/", skill_name, "/", skill_name, ".tscn")).instance()


func reload_attributes() -> void:
	_skills = _get_skills_sheet()


func reload_characters() -> void:
	_character_skills = _get_characters_sheet()
