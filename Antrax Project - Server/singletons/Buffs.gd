extends Node


enum { P_SECOND, INSTANTLY }

signal attributes_reloaded()

onready var _buffs: Dictionary = GDSheets.sheet("Buffs")


func get_buff(buff_name: String) -> Dictionary:
	return _buffs[buff_name]


func get_scene(buff_name: String) -> Resource:
	return load(str("res://src/Buffs/", buff_name, "/", buff_name, ".tscn"))


func reload_attributes() -> void:
	_buffs = GDSheets.sheet("Buffs")
	emit_signal("attributes_reloaded")
