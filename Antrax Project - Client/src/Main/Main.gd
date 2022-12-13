extends Node


const PUPPET_PLAYER: = preload("res://src/KinematicEntities/PuppetPlayer/PuppetPlayer.tscn")
const PLAYER: = preload("res://src/KinematicEntities/Player/Player.tscn")

onready var team_1_spawn: Position3D = $Map/Team1Spawn
onready var team_2_spawn: Position3D = $Map/Team2Spawn
onready var players: = $Players


func _ready() -> void:
	rpc_id(NetworkedMultiplayerENet.TARGET_PEER_SERVER, "spawn_players", Network.own_player_id)


sync func spawn_players(id: int, team: int) -> void:
	var player: KinematicEntity = (PLAYER if id == Network.own_player_id else PUPPET_PLAYER).instance()
	
	player.name = str(id)
	players.add_child(player)
	player.set_network_master(id)
	player.add_to_group(str("team_", team))
	player.global_transform = team_1_spawn.global_transform if team == 1 else team_2_spawn.global_transform
