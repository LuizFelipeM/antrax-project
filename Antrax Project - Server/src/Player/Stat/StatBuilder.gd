extends Object
class_name StatBuilder


var object: Object
var method: String 

## Array of stat names
var created_stat_names: Array


func _init(object: Object, method: String) -> void:
	self.object = object
	self.method = method


func set_value_changed_connector(object: Object, method: String) -> void:
	self.object = object
	self.method = method


func create(name: String, min_value: int, value: = 0, max_value: int = 999999) -> Stat:
	var stat = Stat.new(min_value, value, max_value)
	stat.connect("value_changed", object, method, [name])
	created_stat_names.append(name)
	return stat
