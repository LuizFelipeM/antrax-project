extends CommonBasePlayer
class_name PlayerStatus


func _ready() -> void:
	rpc_id(NetworkedMultiplayerENet.TARGET_PEER_SERVER, "load_player_status")


sync func load_player_status(health_value: float) -> void:
	player._status.set_max_health(health_value)
	player._status.set_health(health_value)


sync func set_health(value: float) -> void:
	player._status.set_health(value)


sync func set_energy(value: float) -> void:
	player._status.set_energy(value)
