extends Object
class_name Stat


signal empty()
signal full()
signal value_changed(value)
signal max_changed(max_value)

var _initial_value: int
var _initial_max_value: int
var _initial_min_value: int

var value: int setget set_value
var max_value: int setget set_max_value
var min_value: int

## An Array of Buffs/Debuffs of StatBuff type
var buffs: = []


func _init(min_value: int, value: = 0, max_value: int = 999999) -> void:
	_initial_min_value = min_value
	_initial_max_value = max_value
	_initial_value = value
	
	self.min_value = min_value
	self.max_value = max_value
	self.value = value


func set_max_value(new_max_value: int) -> void:
	if new_max_value == max_value: return
	
	if max_value > 0:
		var percentual_value: = value/max_value
		value = new_max_value * percentual_value
	
	max_value = new_max_value
	emit_signal("max_changed", max_value)


func set_value(new_value: int) -> void:
	new_value = clamp(new_value, min_value, max_value)
	
	if new_value == value: return
	
	for buff in buffs:
		new_value = clamp(
			buff.execute(
				ExecuteStatBuffCommand.new(new_value, value, min_value, max_value)
			),
			min_value,
			max_value
		)
	value = new_value
	
	if value == min_value:
		emit_signal("empty")
	if value == max_value:
		emit_signal("full")
	
	emit_signal("value_changed", value)


func reset() -> void:
	var initial_delta: = float(_initial_value) / float(_initial_max_value)
	var new_value: = self.max_value * initial_delta
	self.value = int(new_value)


func reset_to_initial() -> void:
	self.min_value = _initial_min_value
	self.max_value = _initial_max_value
	self.value = _initial_value


func to_dictionary() -> Dictionary:
	return {
		min_value = min_value,
		max_value = max_value,
		value = value
	}


func add_buff(buff: StatBuff) -> void:
	buffs.append(buff)
