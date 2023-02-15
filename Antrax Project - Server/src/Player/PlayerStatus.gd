extends Node


signal health_changed(health)
signal energy_changed(energy)

onready var player: KinematicBody = owner

var health: = 100.0
var energy: = 0.0


remote func load_player_status() -> void:
	rpc("load_player_status", health)


func change_health(value: float) -> void:
	if value != 0.0:
		health += value
		emit_signal("health_changed", health)
		rpc("set_health", health, value)


func change_energy(value: float) -> void:
	if value != 0:
		energy += value
		emit_signal("energy_changed", energy)
		rpc("set_energy", energy, value)
