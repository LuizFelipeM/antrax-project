extends Node


const INTERPOLATION_OFFSET: = 50

##	Dictionary type: {
##	!Need to implement the generic GameState using the path instead of player id!
##		[player id]: {
##			T: ClientTimestamp (int),
##			R: RotationDegrees (Vector3)
##			M: Movement (Vector3)
##		}
## 	}
var _states: = {}
## Array of states for skill rewind
var _states_buffer: = []


func _ready() -> void:
	set_physics_process(false)
	Network.connect("match_started", self, "_on_match_started")
	Network.connect("player_disconnected", self, "_on_player_disconnected")


func _physics_process(delta: float) -> void:
	var update_states: = {
		T = OS.get_system_time_msecs()
	}
	for path in _states.keys():
		var node: = get_node_or_null(path)
		if node != null:
			var state: Dictionary = get_state(path)
			update_states[path] = node.physics_process(delta, state)
	_states_buffer.append(_states.duplicate(true))
	while _states_buffer.size() > 3:
		_states_buffer.remove(0)
	rpc_unreliable("update", update_states)


func _on_match_started() -> void:
	set_physics_process(true)


func _on_player_disconnected(id: int) -> void:
	_states.erase(id)


func has_state(node_path: String) -> bool:
	return _states.has(node_path)


func set_state(node: Node, state: Dictionary) -> void:
	var path: = str(node.get_path())
	if not has_state(path) or get_state(path).T < state.T:
		_states[path] = state


func get_state(node_path: String) -> Dictionary:
	return _states[node_path]
