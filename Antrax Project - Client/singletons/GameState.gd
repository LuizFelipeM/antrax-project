extends Node


const INTERPOLATION_OFFSET: = 50

##	Array format = [most_past_state, past_state, rencent_future_state, ...any_other_future_states)
##	Array of Dictionary type: {
##		T: ServerTimestamp (int),
##		[player id]: {
##			T: ClientTimestamp (int),
##			M: Movement (Vector3)
##		}
##	}
var _states_buffer: = []
var _last_state_timestamp: = 0


sync func update(states: Dictionary) -> void:
	if _last_state_timestamp < states.T:
		_last_state_timestamp = states.T
		_states_buffer.append(states)


func _physics_process(delta: float) -> void:
	var render_time = OS.get_system_time_msecs() - INTERPOLATION_OFFSET
	if _states_buffer.size() > 1:
		while _states_buffer.size() > 2 and render_time > _states_buffer[2].T:
			_states_buffer.remove(0)
		
		var factor: = 0.0
		var can_interpolate: bool = _states_buffer.size() > 2
		var can_extrapolate: bool = render_time > _states_buffer[1].T
		
		if can_interpolate:
			factor = _calculate_interpolation_factor(render_time)
		elif can_extrapolate:
			factor = _calculate_extrapolation_factor(render_time)
		
		if can_interpolate or can_extrapolate:
			_update_movement(can_interpolate, factor)


func _update_movement(is_interpolation: bool, factor: float) -> void:
	for key in _states_buffer[1].keys():
		if str(key) == "T" or not _states_buffer[1].has(key):
			continue
		if $"/root/Main/Game/Players".has_node(str(key)):
			var position: = _interpolate(key, factor) if is_interpolation else _extrapolate(key, factor)
			get_node("/root/Main/Game/Players/" + str(key)).movement.update(position)


func _calculate_interpolation_factor(render_time: int) -> float:
	return float(render_time - _states_buffer[1].T) / float(_states_buffer[2].T - _states_buffer[1].T)


func _calculate_extrapolation_factor(render_time: int) -> float:
	return float(render_time - _states_buffer[0].T) / float(_states_buffer[1].T - _states_buffer[0].T) - 1.0


func _interpolate(key: int, factor: float) -> Vector3:
	var new_position: Vector3 = lerp(_states_buffer[1][key].M, _states_buffer[2][key].M, factor)
	return new_position


func _extrapolate(key: int, factor: float) -> Vector3:
	var delta: Vector3 = (_states_buffer[1][key].M - _states_buffer[0][key].M)
	var new_position: Vector3 = _states_buffer[1][key].M + (delta * factor)
	return new_position
