extends Node
class_name CommandHandler


const commands: = {
	disconnect_player = [TYPE_INT],
	get_all_players = [],
	start_match = [],
	reload_skills = [],
	round_win = [TYPE_INT],
	reset_rounds = [],
	change_min_max_rounds = [TYPE_INT, TYPE_INT]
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


func round_win(team: int) -> String:
	if team < 1 and team > 2:
		return "[Command] Invalid team"
	
	GameState.round_win(team)
	return str(
		"[Command] Success current rounds won Team 1 = ",
		GameState.rounds_won[1],
		" | Team 2 = ",
		GameState.rounds_won[2]
	)


func reset_rounds() -> String:
	GameState.reset_rounds()
	return "[Command] Rounds has been reseted"


func change_min_max_rounds(min_rounds: int, max_rounds: int) -> String:
	GameState.change_min_max_rounds(min_rounds, max_rounds)
	return "[Command] Min/Max rounds changed"
