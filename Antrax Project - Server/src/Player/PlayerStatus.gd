extends Node


signal health_changed(health)
signal energy_changed(energy)

var health: = 100.0
var energy: = 0.0


remote func load_player_status() -> void:
	rpc("load_player_status", health)


func change_health(value: float) -> void:
	health += value
	emit_signal("health_changed", health)
	rpc("set_health", health)


func change_energy(value: float) -> void:
	energy += value
	emit_signal("energy_changed", energy)
	rpc("set_energy", energy)
