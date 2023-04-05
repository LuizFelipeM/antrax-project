extends Node
class_name CommandHandler


const commands: = {
	disconnect_player = [TYPE_INT],
	get_all_players = [],
	start_match = [],
	reload_skills = [],
	end_round = [TYPE_INT],
	reset_rounds = [],
	start_round = [],
	change_min_max_rounds = [TYPE_INT, TYPE_INT],
	set_round_duration = [TYPE_REAL],
	change_player_stat = [TYPE_INT, TYPE_STRING, TYPE_INT]
}


func disconnect_player(id: int) -> String:
	Network.disconnect_player(id)
	return str("[Command] Player ", id, " disconnected")


func get_all_players() -> String:
	var players: = []
	for id in Network.players.keys():
		players.push_back(str("ID: ", id, " Name: ", Network.players[id].playerName))
	return str("[Command] ", ", ".join(players))


func start_match() -> String:
	if Network.ready_players.size() < Network.players.size():
		return "[Command] Players not ready"
	
	Network.start_match()
	return "[Command] Match started"


func reload_skills() -> String:
	Skills.reload_attributes()
	return "[Command] Reloaded skill attributes"


func end_round(winner_team: int) -> String:
	if winner_team < 1 and winner_team > 2:
		return "[Command] Invalid team"
	
	GameState.end_round(winner_team)
	return str(
		"[Command] Success current rounds won Team 1 = ",
		GameState.rounds_won[1],
		" | Team 2 = ",
		GameState.rounds_won[2]
	)


func reset_rounds() -> String:
	GameState.reset_rounds()
	return "[Command] Rounds has been reseted"


func start_round() -> String:
	GameState.start_round()
	return "[Command] Round started"


func change_min_max_rounds(min_rounds: int, max_rounds: int) -> String:
	GameState.change_min_max_rounds(min_rounds, max_rounds)
	return "[Command] Min/Max rounds changed"


func set_round_duration(time_in_minutes: float) -> String:
	GameState.set_round_duration(time_in_minutes)
	return "[Command] Round duration set"


func change_player_stat(id: int, stat_name: String, value: int) -> String:
	var players: = get_tree().get_root().get_node("Main/Game/Players")
	var player: = players.get_node_or_null(str(id))
	
	if player == null:
		return str("[Command] Can't find the player with id ", id)
	
	if not stat_name in player._stats:
		return str("[Command] Can't find the stat with name ", stat_name)
	
	player._stats.get(stat_name).value = value
	return "[Command] Stat updated"
