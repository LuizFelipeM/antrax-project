extends Node


signal max_changed(current_max_value)
signal changed(current_value)
signal depleted()

var _initial_value: float
var _max_value: float setget _set_max
var _current: float setget _set_current


func initialize(max_value: float, initial_value: float) -> void:
	_max_value = max_value
	_initial_value = initial_value
	_current = (max_value if initial_value < 0 else initial_value)
	
	emit_signal("max_changed", _max_value)
	emit_signal("changed", _current)


func update_max(value: float) -> void:
	_set_max(_max_value + value)


func update_current(value: float) -> void:
	_set_current(_current + value)


func reset() -> void:
	initialize(_max_value, _initial_value)


func _set_max(new_max: float) -> void:
	_max_value = new_max
	_max_value = max(0.01, new_max)
	emit_signal("max_changed", _max_value)


func _set_current(new_current: float) -> void:
	_current = stepify(clamp(new_current, _initial_value, _max_value), 0.01)
	emit_signal("changed", _current)
	
	if _current == 0:
		emit_signal("depleted")
