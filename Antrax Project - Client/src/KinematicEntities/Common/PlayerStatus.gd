extends CommonBasePlayer
class_name PlayerStatus


const VALUE_INDICATOR: = preload("res://src/Indicators/Value/Value.tscn")


func _ready() -> void:
	rpc_id(NetworkedMultiplayerENet.TARGET_PEER_SERVER, "load_player_status")


sync func load_player_status(health_value: float) -> void:
	player._status.set_max_health(health_value)
	player._status.set_health(health_value)


sync func set_health(health: float, value: float) -> void:
#	create_indicator(value)
	player._status.set_health(health)


sync func set_energy(energy: float, value: float) -> void:
#	create_indicator(value)
	player._status.set_energy(energy)


func create_indicator(value: float) -> void:
	var indicator: Spatial = VALUE_INDICATOR.instance()
	player.add_child(indicator)
	indicator.label.text = str(value)
