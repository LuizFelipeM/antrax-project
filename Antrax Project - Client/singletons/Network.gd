extends Node


signal successfuly_connected_to_server()
signal players_info_updated(players)
signal match_started()

const DEFAULT_IP: = "127.0.0.1"
const DEFAULT_PORT: = 3234

var network: = NetworkedMultiplayerENet.new()

var latency: = 0
var latency_array: = []
var delta_latency: = 0
var client_clock: = 0
var decimal_collector: = 0.0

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


#	Code for client_clock and latency synchronization
#func _physics_process(delta: float) -> void:
#	client_clock += int(delta * 1000) + delta_latency
#	delta_latency = 0
#	decimal_collector += (delta * 1000) - int(delta * 1000)
#	if decimal_collector >= 1.00:
#		client_clock += 1
#		decimal_collector -= 1.00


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
	rpc_id(
		NetworkedMultiplayerENet.TARGET_PEER_SERVER,
		"send_player_info",
		own_player_id,
		own_player_data
#		, OS.get_system_time_msecs()
	)
#	Code for client_clock and latency synchronization
#	var timer: = Timer.new()
#	timer.wait_time = 0.5
#	timer.autostart = true
#	timer.connect("timeout", self, "_on_determine_latency_timer_timeout")
#	add_child(timer)
	emit_signal("successfuly_connected_to_server")


func _on_determine_latency_timer_timeout() -> void:
	rpc_id(NetworkedMultiplayerENet.TARGET_PEER_SERVER, "determine_latency", OS.get_system_time_msecs())


remote func return_latency(client_time: int) -> void:
	latency_array.append((OS.get_system_time_msecs() - client_time) / 2)
	if latency_array.size() == 9:
		var total_latency: = 0
		latency_array.sort()
		var mid_point: int = latency_array[4]
		for i in range(latency_array.size()-1, -1, -1):
			if latency_array[i] > (2 * mid_point) and latency_array[i] > 20:
				latency_array.remove(i)
			else:
				total_latency += latency_array[i]
		delta_latency = (total_latency / latency_array.size()) - latency
		latency = total_latency / latency_array.size()
		print("New latency ", latency)
		print("Delta latency ", delta_latency)
		latency_array.clear()


sync func syncronize(server_time: int, client_time: int) -> void:
	latency = (OS.get_system_time_msecs() - client_time)/2
	client_clock = server_time + latency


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
