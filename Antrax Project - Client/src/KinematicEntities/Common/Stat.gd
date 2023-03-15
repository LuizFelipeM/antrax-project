extends Object
class_name Stat


var value: int
var max_value: int
var min_value: int


func _init(min_value: int, value: = 0, max_value: int = INF) -> void:
	self.min_value = min_value
	self.max_value = max_value
	self.value = value
