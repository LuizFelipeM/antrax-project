extends Node


const PLAYER: = preload("res://src/Player/Player.tscn")

onready var players: = $Players


remote func spawn_players(id: int) -> void:
	var player: = PLAYER.instance()
	player.name = str(id)
	players.add_child(player)
	player.add_to_group(str("team_", Network.players[id].playerTeam))
	rpc("spawn_players", id, Network.players[id].playerTeam)
