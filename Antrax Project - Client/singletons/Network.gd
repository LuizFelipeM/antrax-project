extends Node


signal successfuly_connected_to_server()
signal players_info_updated(players)
signal match_started()

const DEFAULT_IP: = "127.0.0.1"
const DEFAULT_PORT: = 3234

var network: = NetworkedMultiplayerENet.new()

var own_player_id: = 0
var own_player_data: = {}
sync var players: = {}

onready var selected_IP: = DEFAULT_IP
onready var selected_port: = DEFAULT_PORT


func _ready() -> void:
	get_tree().connect("network_peer_connected", self, "_on_player_connected")
	get_tree().connect("network_peer_disconnected", self, "_on_player_disconnected")
	get_tree().connect("connection_failed", self, "_on_connection_failed")
	get_tree().connect("server_disconnected", self, "_on_server_disconnected")


func connect_to_server() -> void:
	get_tree().connect("connected_to_server", self, "_on_connected_to_server")
	network.create_client(selected_IP, selected_port)
	get_tree().set_network_peer(network)


func _on_player_connected(id: int) -> void:
	print("Player: ", id, " connected")


func _on_player_disconnected(id: int) -> void:
	print("Player: ", id, " disconnected")


func _on_connection_failed() -> void:
	print("Connection failed")


func _on_server_disconnected() -> void:
	get_tree().quit()


func _on_connected_to_server() -> void:
	register_player()
	rpc_id(NetworkedMultiplayerENet.TARGET_PEER_SERVER, "send_player_info", own_player_id, own_player_data)
	emit_signal("successfuly_connected_to_server")


func register_player() -> void:
	own_player_id = get_tree().get_network_unique_id()
	own_player_data = Save.data
	players[own_player_id] = own_player_data


func update_own_info(data: = {}) -> void:
	own_player_data = Save.data
	own_player_data.merge(data, true)
	rpc_id(NetworkedMultiplayerENet.TARGET_PEER_SERVER, "send_player_info", own_player_id, own_player_data)


func start_game() -> void:
	rpc_id(NetworkedMultiplayerENet.TARGET_PEER_SERVER, "start_game", own_player_id)


sync func update_players_info() -> void:
	emit_signal("players_info_updated", players)


sync func start_match() -> void:
	emit_signal("match_started")
