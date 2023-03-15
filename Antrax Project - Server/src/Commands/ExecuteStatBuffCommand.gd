extends Object
class_name ExecuteStatBuffCommand


var new_value: int
var current_value: int
var min_value: int
var max_value: int


func _init(new_value: int, current_value: int, min_value: int, max_value: int) -> void:
	self.new_value = new_value
	self.current_value = current_value
	self.min_value = min_value
	self.max_value = max_value
