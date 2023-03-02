extends Object
class_name ObjectStatesHandler


const INTERPOLATION_OFFSET: = 50

var object_states_references: = []
var _owner: Node


func _init(owner: Node) -> void:
	_owner = owner


## Fabric used to generate ObjectStates instances and process control
## object is the node of reference used for ObjectStates class instance
## unecessary_keys is a string array of keys not necessary on the processing
func generate(object: Node, unecessary_keys: = []) -> ObjectStates:
	var instance: = ObjectStates.new(object, unecessary_keys)
	object_states_references.append(instance)
	return instance


func process() -> Dictionary:
	var output: = { T = OS.get_system_time_msecs() }
	
	for i in range(object_states_references.size()-1, -1, -1):
		var object_states: ObjectStates = object_states_references[i]
		if not validate_object_states(object_states):
			if not object_states.is_queued_for_deletion():
				object_states.free()
			object_states_references.remove(i)
			continue
		if object_states.states.keys().size() > 0:
			output[get_relative_path(object_states)] = object_states.states
	
	return output


func can_process() -> bool:
	if object_states_references.size() == 0:
		return false
	
	for object_states in object_states_references:
		if object_states.states.keys().size() > 0:
			return true
	
	return false


func validate_object_states(object_states: ObjectStates) -> bool:
	return (
		object_states != null and
		is_instance_valid(object_states) and
		object_states.validate_object()
	)


func get_relative_path(object_states: ObjectStates) -> String:
	return str(_owner.get_path_to(object_states.object))
