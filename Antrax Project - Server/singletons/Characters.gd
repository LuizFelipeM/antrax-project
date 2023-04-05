extends Node


signal attributes_reloaded()

onready var _character_attributes: Dictionary = GDSheets.sheet("Characters")
onready var _character_skills: Dictionary = GDSheets.sheet("CharactersSkills")


func get_character(character_id: String) -> Character:
	if not _character_attributes.has(character_id): return null
	return Character.new(character_id, _character_attributes[character_id])


func get_skills(character: String) -> Dictionary:
	return _character_skills[character]


func reload_attributes() -> void:
	_character_attributes = GDSheets.sheet("Characters")
	_character_skills = GDSheets.sheet("CharactersSkills")
	emit_signal("attributes_reloaded")
