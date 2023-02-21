extends Node


const INTERPOLATION_OFFSET: = 50

##	Array format = [most_past_state, past_state, rencent_future_state, ...any_other_future_states)
##	Array of Dictionary type: {
##		T: ServerTimestamp (int),
##		[node path]: Movement (Vector3)
##	}
var _states_buffer: = []
var _last_state_timestamp: = 0


sync func update(states: Dictionary) -> void:
	if _last_state_timestamp < states.T and states.keys().size() > 1:
		_last_state_timestamp = states.T
		_states_buffer.append(states)


func _physics_process(delta: float) -> void:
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
			_update_movement(can_interpolate, factor)


func _update_movement(is_interpolation: bool, factor: float) -> void:
	for key in _states_buffer[1].keys():
		if key == "T" or not _states_buffer[1].has(key):
			continue
		var node: = get_node_or_null(key)
		if node != null:
			var position: = _interpolate(key, factor) if is_interpolation else _extrapolate(key, factor)
			node.update(position)


func _calculate_interpolation_factor(render_time: int) -> float:
	return float(render_time - _states_buffer[1].T) / float(_states_buffer[2].T - _states_buffer[1].T)


func _calculate_extrapolation_factor(render_time: int) -> float:
	return float(render_time - _states_buffer[0].T) / float(_states_buffer[1].T - _states_buffer[0].T) - 1.0


func _interpolate(key: String, factor: float) -> Vector3:
	var new_position: Vector3 = lerp(_states_buffer[1][key], _states_buffer[2][key], factor)
	return new_position


func _extrapolate(key: String, factor: float) -> Vector3:
	var delta: Vector3 = (_states_buffer[1][key] - _states_buffer[0][key])
	var new_position: Vector3 = _states_buffer[1][key] + (delta * factor)
	return new_position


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
