extends Control


onready var connected_players: = $MarginContainer/VBoxContainer/ConnectedPlayers/Count
onready var ready_players: = $MarginContainer/VBoxContainer/ReadyPlayers/Count


func _process(_delta: float) -> void:
	connected_players.text = str(Network.connected_clients.keys().size())
	var status_players: = get_status_players_count()
	ready_players.text = str(status_players.ready_count)


func _on_StartGame_pressed():
	Network.start_game()


func get_status_players_count() -> Dictionary:
	var ready_count: = 0
	
	for client_id in Network.connected_clients.keys():
		var client = Network.connected_clients[client_id]
		if client.has("remote_client") and client.remote_client.is_ready:
			ready_count += 1
	
	return { ready_count = ready_count }
