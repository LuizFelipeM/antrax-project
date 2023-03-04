extends Object
class_name ObjectsStatesHandler


signal update(key, value)

const INTERPOLATION_OFFSET: = 50

##	Array format = [most past state, past state, rencent future state, ...any other future states]
##	Array of Dictionary type: {
##		T: ServerTimestamp (int),
##		...object
##	}
var _states_buffer: = []
var _last_state_timestamp: = 0


func add(state: Dictionary) -> void:
	if _last_state_timestamp < state.T:
		_last_state_timestamp = state.T
		_states_buffer.append(state)


## object is the reference object where the method of the key_to_method is
## key_to_method a Dictionary of { [key]: "method" } with method binding for each key invocation
func process(object: Object, key_to_method: Dictionary) -> void:
	var render_time = OS.get_system_time_msecs() - INTERPOLATION_OFFSET
	if _states_buffer.size() > 1:
		while _states_buffer.size() > 2 and render_time > _states_buffer[2].T:
			_states_buffer.remove(0)
		
		var factor: = 0.0
		var can_interpolate: bool = _check_states(1, 2) and _states_buffer.size() > 2
		var can_extrapolate: bool =  _check_states(0, 1) and render_time > _states_buffer[1].T
		
		if can_interpolate:
			factor = _calculate_interpolation_factor(render_time)
		elif can_extrapolate:
			factor = _calculate_extrapolation_factor(render_time)
		
		if can_interpolate or can_extrapolate:
			for key in key_to_method.keys():
				_update(funcref(object, key_to_method[key]), can_interpolate, factor, key)


func _update(func_ref: FuncRef, is_interpolation: bool, factor: float, state_key: String) -> void:
	for object_key in _states_buffer[1].keys():
		if object_key == "T" or not _states_buffer[1].has(object_key):
			continue
		
		var value = _interpolate(object_key, factor, state_key) if is_interpolation else _extrapolate(object_key, factor, state_key)
		func_ref.call_func(state_key, str(object_key), value)


func _calculate_interpolation_factor(render_time: int) -> float:
	return float(render_time - _states_buffer[1].T) / float(_states_buffer[2].T - _states_buffer[1].T)


func _calculate_extrapolation_factor(render_time: int) -> float:
	return float(render_time - _states_buffer[0].T) / float(_states_buffer[1].T - _states_buffer[0].T) - 1.0


func _interpolate(key: String, factor: float, factor_key: String):
	if _states_buffer[1][key][factor_key] is Quat and _states_buffer[2][key][factor_key] is Quat:
		return _states_buffer[1][key][factor_key].slerp(_states_buffer[2][key][factor_key], factor)
	
	var new_value = lerp(_states_buffer[1][key][factor_key], _states_buffer[2][key][factor_key], factor)
	return new_value


func _extrapolate(key: String, factor: float, factor_key: String):
	var delta = (_states_buffer[1][key][factor_key] - _states_buffer[0][key][factor_key])
	var new_value = _states_buffer[1][key][factor_key] + (delta * factor)
	return new_value


func _check_states(first_state_index: int, second_state_index: int) -> bool:
	if _states_buffer.size() < (first_state_index+1) or _states_buffer.size() < (second_state_index+1):
		return false
	
	var first_keys: Array = _states_buffer[first_state_index].keys()
	var second_keys: Array = _states_buffer[second_state_index].keys()
	
	if first_keys.size() != second_keys.size():
		return false
	
	for key in first_keys:
		if not second_keys.has(key):
			return false
	
	return true
