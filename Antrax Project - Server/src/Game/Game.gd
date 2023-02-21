extends Node


const PLAYER: = preload("res://src/Player/Player.tscn")

onready var team_1_spawn: Position3D = $Map/Team1Spawn
onready var team_2_spawn: Position3D = $Map/Team2Spawn
onready var players: = $Players


func _ready() -> void:
	Network.connect("player_disconnected", self, "_on_player_disconnected")


#remote func spawn_players(id: int, character: String) -> void:
remote func spawn_players(id: int) -> void:
	var player: = PLAYER.instance()
	var team: int = Network.players[id].playerTeam
	
	player.name = str(id)
	player.id = id
#	player.character = character
	player.character = "Ranged"
	players.add_child(player)
	player.add_to_group(str("team_", team))
	player.global_transform = team_1_spawn.global_transform if team == 1 else team_2_spawn.global_transform
	rpc("spawn_players", id, player.global_transform)


func _on_player_disconnected(id: int) -> void:
	var player: = players.get_node(str(id))
	player.remove()
