extends Node


signal players_updated()
signal round_started(durantion)
signal preparation_round_started(duration)
signal match_started()
signal match_ended()

var players: = {}
sync var rounds_won: = {
	1: 0,
	2: 0
}


func _ready() -> void:
	Network.connect("successfuly_connected_to_server", self, "_on_connected_to_server")


sync func start_round(duration: float) -> void:
	emit_signal("round_started", duration)


sync func start_preparation_round(duration: float) -> void:
	emit_signal("preparation_round_started", duration)


sync func start_match() -> void:
	emit_signal("match_started")


sync func end_match() -> void:
	emit_signal("match_ended")


sync func update_players(players: Dictionary) -> void:
	self.players = players
	emit_signal("players_updated")


func update_player_data(data: Dictionary) -> void:
	var updated_player_data: = {}
	if players.has(Network.own_player_id):
		updated_player_data.merge(players[Network.own_player_id])
	updated_player_data.merge(data, true)
	players[Network.own_player_id] = updated_player_data
	rpc_id(
		NetworkedMultiplayerENet.TARGET_PEER_SERVER,
		"update_player",
		Network.own_player_id,
		updated_player_data
	)


func player_ready() -> void:
	rpc_id(NetworkedMultiplayerENet.TARGET_PEER_SERVER, "player_ready", Network.own_player_id)


func _on_connected_to_server() -> void:
	update_player_data({ name = Save.data.playerName }) ## Change to only name instead of playerName
