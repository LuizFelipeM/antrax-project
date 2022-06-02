extends Node


const SERVER_IP: = "127.0.0.1"
const SERVER_PORT: = 3333

var client: NetworkedMultiplayerENet
var _nickname: String


func connect_to_server(nickname: String):
	if nickname != null and nickname != "":
		_nickname = nickname
		
		client = NetworkedMultiplayerENet.new()
		client.connect("connection_succeeded", self, "_on_connection_succeeded")
		client.create_client(SERVER_IP, SERVER_PORT)
		
		get_tree().network_peer = client
		print("[Network] Created client successfully")


func _on_connection_succeeded():
	var remote_client = load("res://network/RemoteClient/RemoteClient.tscn").instance()
	var id: = get_tree().get_network_unique_id()
	
	remote_client.set_name(str(id))
	remote_client.set_id(id)
	
	get_tree().get_root().add_child(remote_client)
	register_player()


func register_player() -> void:
	rpc_id(
		NetworkedMultiplayerPeer.TARGET_PEER_SERVER,
		"register_player",
		_nickname,
		OS.get_unique_id()
	)
