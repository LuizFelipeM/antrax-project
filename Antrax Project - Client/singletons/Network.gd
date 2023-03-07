extends Node


signal successfuly_connected_to_server()

const DEFAULT_IP: = "127.0.0.1"
const DEFAULT_PORT: = 3234

onready var selected_IP: = DEFAULT_IP
onready var selected_port: = DEFAULT_PORT

var network: = NetworkedMultiplayerENet.new()

var own_player_id: = 0
var own_player_data: = {}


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
	print("Player ", id, " connected")


func _on_player_disconnected(id: int) -> void:
	print("Player ", id, " disconnected")


func _on_connection_failed() -> void:
	print("Connection failed")


func _on_server_disconnected() -> void:
	get_tree().quit()


func _on_connected_to_server() -> void:
	own_player_id = get_tree().get_network_unique_id()
	emit_signal("successfuly_connected_to_server")
