extends Node


signal player_connected(id)
signal player_disconnected(id)

var network: = NetworkedMultiplayerENet.new()
var port: = 3234
var max_players: = 6

## Array of player ids
var connected_players: = []
#var players: = {}
#var ready_players: = []


func _ready() -> void:
	start_server()


func start_server() -> void:
	network.create_server(port, max_players)
	get_tree().set_network_peer(network)
	
	network.connect("peer_connected", self, "_on_player_connected")
	network.connect("peer_disconnected", self, "_on_player_disconnected")


func _on_player_connected(id: int) -> void:
	Console.println(str("[Network] Player ", id, " connected"))
	connected_players.append(id)
	emit_signal("player_connected", id)


func _on_player_disconnected(id: int) -> void:
	Console.println(str("[Network] Player ", id, " disconnected"))
	connected_players.erase(id)
	emit_signal("player_disconnected", id)


func disconnect_player(id: int) -> void:
	network.disconnect_peer(id)


#func erase_player_and_update_client(id: int) -> void:
#	players.erase(id)
#	if ready_players.has(id):
#		ready_players.erase(id)
#	update_players_in_client()


#remote func send_player_info(id: int, data: Dictionary) -> void:
#	players[id] = data
#	update_players_in_client()


#func update_players_in_client() -> void:
#	rset("players", players)
#	rpc("update_players_info")
