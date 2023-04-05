extends Node


signal attributes_reloaded()

onready var _buffs: Dictionary = GDSheets.sheet("Buffs")


func get_buff(id: String) -> Buff:
	if not _buffs.has(id): return null
	return Buff.new(id, _buffs[id])


func get_scene(buff_name: String) -> Resource:
	return load(str("res://src/Buffs/", buff_name, "/", buff_name, ".tscn"))


func reload_attributes() -> void:
	_buffs = GDSheets.sheet("Buffs")
	emit_signal("attributes_reloaded")
