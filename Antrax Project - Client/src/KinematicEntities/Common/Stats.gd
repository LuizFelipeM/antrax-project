extends CommonBasePlayer
class_name Stats


const VALUE_INDICATOR: = preload("res://src/Indicators/Value/Value.tscn")

var stats: = {}


func _ready() -> void:
	rpc_id(NetworkedMultiplayerENet.TARGET_PEER_SERVER, "load_stats")


sync func stats_callback(stats_dictionary: Dictionary) -> void:
	stats = stats_dictionary
	player.status.set_max_health(stats.health.max_value)
	player.status.set_health(stats.health.value)
	player.status.set_max_energy(stats.energy.max_value)
	player.status.set_energy(stats.energy.value)


sync func set_stat(value: int, stat_name: String) -> void:
	stats[stat_name].value = value
	print(stat_name, " = ", value)
	if stat_name == "health":
#		create_indicator(value)
		player.status.set_health(value)
	if stat_name == "energy":
#		create_indicator(value)
		player.status.set_energy(value)


func create_indicator(value: float) -> void:
	var indicator: Spatial = VALUE_INDICATOR.instance()
	player.add_child(indicator)
	indicator.label.text = str(value)
