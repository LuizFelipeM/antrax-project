extends Node


signal successfuly_connected_to_server()

const DEFAULT_IP: = "127.0.0.1"
const DEFAULT_PORT: = 3234

var network: = NetworkedMultiplayerENet.new()

var local_player_id: = 0
sync var players: = {}
sync var player_data: = {}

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
	print("Server disconnected")


func _on_connected_to_server() -> void:
	register_player()
	rpc_id(NetworkedMultiplayerENet.TARGET_PEER_SERVER, "send_player_info", local_player_id, player_data)
	emit_signal("successfuly_connected_to_server")


func register_player() -> void:
	local_player_id = get_tree().get_network_unique_id()
	player_data = Save.data
	players[local_player_id] = player_data


sync func update_waiting_room() -> void:
	pass
