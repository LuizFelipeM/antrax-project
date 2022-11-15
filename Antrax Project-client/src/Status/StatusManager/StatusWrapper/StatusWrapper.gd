extends Node


signal max_changed(current_max_value)
signal changed(current_value)
signal depleted()

var _max_value: float setget _set_max
var _current: float setget _set_current


func initialize(max_value: float, initial_value: float) -> void:
	_max_value = max_value
	_current = (max_value if initial_value < 0 else initial_value)
	
	emit_signal("max_changed", _max_value)
	emit_signal("changed", _current)


func update_max(value: float) -> void:
	_set_max(_max_value + value)


func update_current(value: float) -> void:
	_set_current(_current + value)


func _set_max(new_max: float) -> void:
	_max_value = new_max
	_max_value = max(1, new_max)
	emit_signal("max_changed", _max_value)


func _set_current(new_current: float) -> void:
	_current = new_current
	_current = clamp(_current, 0, _max_value)
	emit_signal("changed", _current)
	
	if _current == 0:
		emit_signal("depleted")
