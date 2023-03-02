extends Object
class_name ObjectStates


## Array of the last 3 states for rewind and lag compensation
var _states_buffer: = []
var _unecessary_keys: = ["T"]

## Object of reference
var object: Node
## Current states
var states: = {} setget set_states, get_states


func _init(object: Node, unecessary_keys: = []) -> void:
	self.object = object
	_unecessary_keys.append_array(unecessary_keys)


func set_states(new_states: Dictionary) -> void:
	# Client/Input timestamp validation
	if new_states.keys().size() > 0 and (not (states.has("T") and new_states.has("T")) or states.T < new_states.T):
		_states_buffer.append(states.duplicate(true))
		states = new_states
		while _states_buffer.size() > 3:
			_states_buffer.remove(0)


func get_states() -> Dictionary:
	var output: = states.duplicate(true)
	for key in _unecessary_keys:
		output.erase(key)
	return output


func get_all_states() -> Dictionary:
	return states


func validate_object() -> bool:
	return (
		object != null and
		is_instance_valid(object)
	)
