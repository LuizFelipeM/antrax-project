extends Node


const SERVER_IP: = "127.0.0.1"
const SERVER_PORT: = 3333

var client: NetworkedMultiplayerENet
var remote_client: RemoteClient
var nickname: String


func connect_to_server(nick: String) -> void:
	if nick != null and nick != "":
		nickname = nick
		
		client = NetworkedMultiplayerENet.new()
		client.connect("connection_succeeded", self, "_on_connection_succeeded")
		client.create_client(SERVER_IP, SERVER_PORT)
		
		get_tree().network_peer = client
		print("[Network] Created client successfully")


func _on_connection_succeeded() -> void:
	register_remote_client(get_tree().get_network_unique_id())
	register_player()


func register_player() -> void:
	rpc_id(
		NetworkedMultiplayerPeer.TARGET_PEER_SERVER,
		"register_player",
		nickname
	)


func register_remote_client(id: int) -> void:
	remote_client = load("res://network/RemoteClient/RemoteClient.tscn").instance()
	
	remote_client.set_name(str(id))
	remote_client.set_id(id)
	
	get_tree().get_root().add_child(remote_client)


remote func start_game(clients: Dictionary) -> void:
	for client_id in clients.keys():
		if client_id != get_tree().get_network_unique_id():
			register_remote_client(client_id)
	get_tree().change_scene("res://src/Main/Game.tscn")
