extends Node


const PORT: = 3333
const MAX_PLAYERS: = 10

var connected_clients: = []
var server: NetworkedMultiplayerENet


func _ready():
	get_tree().connect("network_peer_connected", self, "_on_network_peer_connected")
	get_tree().connect("network_peer_disconnected", self, "_on_network_peer_disconnected")
	
	server = NetworkedMultiplayerENet.new()
	server.create_server(PORT, MAX_PLAYERS)
	get_tree().network_peer = server
	Logger.info("[Server] Created server successfully")


func _on_network_peer_connected(id: int):
	Logger.info("[Server] [_on_network_peer_connected] Client " + str(id) + " connected")
	
	var client = load("res://network/RemoteClient/RemoteClient.tscn").instance()
	
	client.set_name(str(id))
	client.set_id(id)
	
	get_tree().get_root().add_child(client)
	connected_clients.append({ id = id, client = client })


func _on_network_peer_disconnected(id: int):
	Logger.info("[Server] [_on_network_peer_disconnected] Client " + str(id) + " disconnected")
	
	var remove: int
	for i in connected_clients.size():
		if connected_clients[i].id == id:
			remove = i
			break
	if remove != null:
		connected_clients.remove(remove)
	var node: = get_tree().get_root().get_node(str(id))
	node.queue_free()


remote func register_player(nickname: String, id: String) -> void:
	Logger.info("[Server] [register_player] nickname " + nickname + " and id " + id)
