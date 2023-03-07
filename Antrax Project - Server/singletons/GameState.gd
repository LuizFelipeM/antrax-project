extends Node


signal match_started()
signal match_ended()
signal round_started()
signal round_ended()

## Round time in minutes 3 minutes
var round_duration: = 3.0
## Preparation time in seconds
#var preparation_time: = 30.0
var preparation_time: = 5.0 # Just for test
var max_rounds: = 5
var min_rounds_to_win_a_match: = 3
var rounds_won: = {
	1: 0,
	2: 0
}

var ready_players: = []
var players: = {}


func _ready() -> void:
	Network.connect("player_connected", self, "_on_player_connected")
	Network.connect("player_disconnected", self, "_on_player_disconnected")


remote func update_player(id: int, data: Dictionary) -> void:
	update_player_data(id, data)
	if players[id].ready and not ready_players.has(id):
		player_ready(id)
	if not players[id].ready and ready_players.has(id):
		ready_players.erase(id)


remote func player_ready(id: int) -> void:
	ready_players.append(id)
	if ready_players.size() > 1 and  all_players_are_ready():
		start_match()


func all_players_are_ready() -> bool:
	if Network.connected_players.size() != ready_players.size():
		return false
	for id in Network.connected_players:
		if (
			not ready_players.has(id) or
			ready_players.count(id) != Network.connected_players.count(id)
		):
			 return false
	return true


func start_match() -> void:
	Console.println(str("[GameState] Start match"))
	rpc("start_match")
	start_preparation_round()
	emit_signal("match_started")


func start_preparation_round() -> void:
	get_tree().create_timer(preparation_time)\
		.connect("timeout", self, "start_round")
	rpc("start_preparation_round", preparation_time)


func start_round() -> void:
	Console.println(str("[GameState] Round ", rounds_won[1] + rounds_won[2], "/", max_rounds, " started"))
	## Using self to get the seconds conversion of round_duration
	get_tree().create_timer(convert_to_secs(round_duration))\
		.connect("timeout", self, "_on_RoundTimer_timeout")
	rpc("start_round", convert_to_secs(round_duration))
	emit_signal("round_started")


func end_round(winner_team: int) -> void:
	Console.println(str("[GameState] Round ", rounds_won[1] + rounds_won[2], "/", max_rounds, " ended winner = ", winner_team))
	if winner_team == 1 or winner_team == 2:
		rounds_won[winner_team] += 1
	
	rset("rounds_won", rounds_won)
	
	var winner: = get_winner_team()
	if winner != 0:
		end_match(winner)
		reset_rounds()
	else:
		start_preparation_round()
	
	emit_signal("round_ended")


func end_match(winner: int) -> void:
	Console.println(str("[GameState] Match ended winner team = ", winner))
	emit_signal("match_ended")
	rpc("end_match")


func reset_rounds() -> void:
	rounds_won = { 1: 0, 2: 0 }
	rset("rounds_won", rounds_won)


func get_winner_team() -> int:
	var winner_team: int = 0
	for team in rounds_won.keys():
		if rounds_won[team] > min_rounds_to_win_a_match:
			winner_team = team
			break
	if (rounds_won[1] + rounds_won[2]) >= max_rounds:
		winner_team = rounds_won[1] if rounds_won[1] > rounds_won[2] else rounds_won[2]
	return winner_team


func _on_RoundTimer_timeout() -> void:
	end_round(2)


func _on_player_connected(id: int) -> void:
	update_player_data(id, { name = "Unknown", team = 1, ready = false })


func _on_player_disconnected(id: int) -> void:
	if ready_players.has(id):
		ready_players.erase(id)
	if players.has(id):
		players.erase(id)


func update_player_data(id: int, data: Dictionary) -> void:
	var updated_player_data: Dictionary = {}
	if players.has(id):
		updated_player_data.merge(players[id])
	updated_player_data.merge(data, true)
	players[id] = updated_player_data
	rpc("update_players", players)


func change_min_max_rounds(min_rounds: int, max_rounds: int) -> void:
	if max_rounds > 0:
		self.max_rounds = max_rounds
	if min_rounds > 0:
		min_rounds_to_win_a_match = min_rounds


func convert_to_secs(value: float) -> float:
	return value * 60.0
