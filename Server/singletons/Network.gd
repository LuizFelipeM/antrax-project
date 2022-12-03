extends Node


const PORT: = 3333
const MAX_PLAYERS: = 10

# connected_client example network_unique_id = { remote_client, nickname }
var connected_clients: = {}
var server: NetworkedMultiplayerENet


func _ready() -> void:
	connect("connected_clients_changed", self, "_on_connected_clients_changed")
	get_tree().connect("network_peer_connected", self, "_on_network_peer_connected")
	get_tree().connect("network_peer_disconnected", self, "_on_network_peer_disconnected")
	
	server = NetworkedMultiplayerENet.new()
	server.create_server(PORT, MAX_PLAYERS)
	get_tree().network_peer = server
	Logger.info("[Server] Created server successfully")


func _on_network_peer_connected(id: int) -> void:
	Logger.info("[Server] [_on_network_peer_connected] Client " + str(id) + " connected")
	
	var client = load("res://network/RemoteClient/RemoteClient.tscn").instance()
	
	client.set_name(str(id))
	client.set_id(id)
	
	get_tree().get_root().add_child(client)
	connected_clients[id] = { remote_client = client }


func _on_network_peer_disconnected(id: int) -> void:
	Logger.info("[Server] [_on_network_peer_disconnected] Client " + str(id) + " disconnected")
	
	if connected_clients.has(id):
		connected_clients.erase(id)
	get_tree().get_root().get_node(str(id)).queue_free()


func start_game() -> void:
	rpc("start_game", get_ready_clients())


func get_ready_clients() -> Dictionary:
	var ready_clients: = {}
	for id in connected_clients.keys():
		if connected_clients[id].remote_client.is_ready:
			ready_clients[id] = connected_clients[id]
	return ready_clients


remote func register_player(nickname: String) -> void:
	var id: = get_tree().get_rpc_sender_id()
	connected_clients[id].nickname = nickname
