extends Node


signal stat_buffs_changed()

## Array of buffs that affect stats
var stat_buffs: = []


func add_stat_buff(buff: StatModification) -> void:
	stat_buffs.append(buff)
	emit_signal("stat_buffs_changed")


func remove_stat_buff(buff: StatModification) -> void:
	stat_buffs.erase(buff)
	emit_signal("stat_buffs_changed")


func add_buff(buff: StatModification) -> void:
	stat_buffs.append(buff)
	emit_signal("stat_buffs_changed")


func remove_buff(buff: StatModification) -> void:
	stat_buffs.erase(buff)
	emit_signal("stat_buffs_changed")
