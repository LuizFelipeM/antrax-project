extends Node


const PUPPET_PLAYER: = preload("res://src/KinematicEntities/PuppetPlayer/PuppetPlayer.tscn")
const PLAYER: = preload("res://src/KinematicEntities/Player/Player.tscn")

onready var states_handler: = ObjectsStatesHandler.new()


func _ready() -> void:
	GameState.connect("match_ended", self, "_on_match_ended")
#	GameState.connect("match_started", self, "_on_match_started")


#func _on_match_started() -> void:
#	rpc_id(NetworkedMultiplayerENet.TARGET_PEER_SERVER, "spawn_players", Network.own_player_id)


#sync func spawn_players(id: int, transform: Transform) -> void:
#	var player: KinematicEntity = (PLAYER if id == Network.own_player_id else PUPPET_PLAYER).instance()
#	var team: int = Network.players[id].playerTeam
#
#	player.name = str(id)
#	add_child(player)
#	player.set_network_master(id)
#	player.add_to_group(str("team_", team))
#	player.global_transform = transform


sync func spawn_players(players_initial_transform: Dictionary) -> void:
	for id in GameState.players.keys():
		var player_data: Dictionary = GameState.players[id]
		var player: KinematicEntity = (PLAYER if id == Network.own_player_id else PUPPET_PLAYER).instance()
		var team: int = player_data.team

		player.name = str(id)
		add_child(player)
		player.set_network_master(id)
		player.add_to_group(str("team_", team))
		player.global_transform = players_initial_transform[id]


func _on_match_ended() -> void:
	for player in get_children():
		NodeHelper.safe_queue_free(player)


sync func update(states: Dictionary) -> void:
	if states.keys().size() > 1:
		states_handler.add(states)


func _physics_process(delta: float) -> void:
	states_handler.process(self,
	{
		M = "_on_Movement_update",
		R = "_on_Rotation_update"
	})


func _on_Movement_update(_state_key: String, object_key: String, value: Vector3) -> void:
	var player: KinematicEntity = get_node_or_null(object_key)
	if player != null:
		player.global_transform.origin = value


func _on_Rotation_update(_state_key: String, object_key: String, value: Quat) -> void:
	var player: KinematicEntity = get_node_or_null(object_key)
	if player != null:
		player.global_transform.basis = Basis(value)
