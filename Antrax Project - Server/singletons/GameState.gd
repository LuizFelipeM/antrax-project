extends Node


const INTERPOLATION_OFFSET: = 50

##	Dictionary type: {
##	[player id]: {
##		T: ClientTimestamp (int),
##		R: RotationDegrees (Vector3)
##		M: Movement (Vector3)
##	}
## }
var _states: = {}
## Array of states
var _states_buffer: = []
var _players: = {}


func _ready() -> void:
	set_physics_process(false)
	Network.connect("match_started", self, "_on_match_started")
	Network.connect("player_disconnected", self, "_on_player_disconnected")


func _physics_process(delta: float) -> void:
	var update_states: = {
		T = OS.get_system_time_msecs()
	}
	for id in _states.keys():
		var state: Dictionary = get_state(id)
		update_states[id] = {
			T = state.T,
			M = _players[id].movement.process(state.M, state.R)
		}
	_states_buffer.append(_states.duplicate(true))
	while _states_buffer.size() > 3:
		_states_buffer.remove(0)
	rpc_unreliable("update", update_states)


func _on_match_started() -> void:
	set_physics_process(true)


func _on_player_disconnected(id: int) -> void:
	_states.erase(id)
	_players.erase(id)


func has_state(id: int) -> bool:
	return _states.has(id)


func set_state(player: KinematicBody, state: Dictionary) -> void:
	if not has_state(player.id) or get_state(player.id).T < state.T:
		_states[player.id] = state
		if not _players.has(player.id):
			_players[player.id] = player


func get_state(id: int) -> Dictionary:
	return _states[id]
