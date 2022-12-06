extends Node


var network: = NetworkedMultiplayerENet.new()
var port: = 3234
var max_players: = 6

var players: = {}


func _ready() -> void:
	start_server()


func start_server() -> void:
	network.create_server(port, max_players)
	get_tree().set_network_peer(network)
	
	network.connect("peer_connected", self, "_on_player_connected")
	network.connect("peer_disconnected", self, "_on_player_disconnected")
	
	print("Server started")


func _on_player_connected(id: int) -> void:
	print("Player ", id, " connected")


func _on_player_disconnected(id: int) -> void:
	print("Player ", id, " disconnected")


remote func send_player_info(id: int, data: Dictionary) -> void:
	players[id] = data
	rset("players", players)
	rpc("update_waiting_room")
