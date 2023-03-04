extends Node


signal attributes_reloaded()

onready var _character_attributes: Dictionary = GDSheets.sheet("Characters")
onready var _character_skills: Dictionary = GDSheets.sheet("CharactersSkills")


func get_attributes(character: String) -> Dictionary:
	return _character_attributes[character]


func get_skills(character: String) -> Dictionary:
	return _character_skills[character]


func reload_attributes() -> void:
	_character_attributes = GDSheets.sheet("Characters")
	_character_skills = GDSheets.sheet("CharactersSkills")
	emit_signal("attributes_reloaded")
