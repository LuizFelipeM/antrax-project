extends Node


const PLAYER: = preload("res://src/Player/Player.tscn")

export var team_1_spawn_path: NodePath
export var team_2_spawn_path: NodePath

onready var team_1_spawn: Position3D = get_node(team_1_spawn_path) 
onready var team_2_spawn: Position3D = get_node(team_2_spawn_path) 
onready var objects_states_handler: = ObjectStatesHandler.new(self)


func _ready() -> void:
	Network.connect("player_disconnected", self, "_on_player_disconnected")
	GameState.connect("match_started", self, "_on_match_started")
	GameState.connect("match_ended", self, "_on_match_ended")
	GameState.connect("round_ended", self, "_on_round_ended")


func _physics_process(delta: float) -> void:
	if objects_states_handler.can_process():
		var states: = objects_states_handler.process()
		rpc_unreliable("update", states)


#remote func spawn_players(id: int, character: String) -> void:
remote func spawn_players(id: int) -> void:
	var player: Player = PLAYER.instance()
	var team: int = Network.players[id].team
	
	player.name = str(id)
	player.id = id
#	player.character = character
	player.character = "Ranged"
	player.object_states = objects_states_handler.generate(player)
	add_child(player)
	player.add_to_group(str("team_", team))
	player.skills.state_machine.player_skills.DeployDefuse = "Deploy" if team == 1 else "Defuse"
	player.skills.state_machine.get_node("DeployDefuse").set_skill_and_attributes()
	set_player_team_position(player)
	rpc("spawn_players", id, player.global_transform)


func _on_player_disconnected(id: int) -> void:
	var node: = get_node_or_null(str(id))
	if node != null:
		node.remove()


func _on_match_started() -> void:
	var players_initial_transform: = {}
	for id in GameState.players.keys():
		var player_data: Dictionary = GameState.players[id]
		var player: Player = PLAYER.instance()
		var team: int = player_data.team
		
		player.name = str(id)
		player.id = id
		player.character = player_data.character
		player.object_states = objects_states_handler.generate(player)
		add_child(player)
		player.add_to_group(str("team_", team))
		player.skills.state_machine.player_skills.DeployDefuse = "Deploy" if team == 1 else "Defuse"
		player.skills.state_machine.get_node("DeployDefuse").set_skill_and_attributes()
		set_player_team_position(player)
		players_initial_transform[id] = player.global_transform
	rpc("spawn_players", players_initial_transform)


func _on_match_ended() -> void:
	for player in get_children():
		if player is Player:
			player.remove()


func _on_round_ended() -> void:
	for player in get_children():
		set_player_team_position(player)


func set_player_team_position(player: Player) -> void:
	if Teams.get_team(player).name == Teams.PROPS.TEAM_1.name:
		player.global_transform = team_1_spawn.global_transform 
	else:
		player.global_transform = team_2_spawn.global_transform
