extends Node


signal round_started()
signal round_ended()

## Round time in minutes 3 minutes (180 seconds)
#var round_duration: = 180.0 setget set_round_duration, get_round_duration 
var round_duration: = 20.0 # Just for tests
## Preparation time in seconds
#var preparation_time: = 30.0
var preparation_time: = 10.0  # Just for tests
#var max_rounds: = 5 
var max_rounds: = 1 # Just for tests
var min_rounds_to_win_a_match: = 3
var rounds_won: = { 1: 0, 2: 0 }


func _ready() -> void:
	Network.connect("match_started", self, "start_preparation_round")


func start_round() -> void:
	Console.println(str("[GameState] Round ", rounds_won[1] + rounds_won[2], "/", max_rounds, " started"))
	get_tree().create_timer(self.round_duration)\
		.connect("timeout", self, "_on_RoundTimer_timeout")
	rpc("start_round", self.round_duration)
	emit_signal("round_started")


func end_round(winner_team: int) -> void:
	Console.println(str("[GameState] Round ", rounds_won[1] + rounds_won[2], "/", max_rounds, " ended winner = ", winner_team))
	if winner_team == 1 or winner_team == 2:
		rounds_won[winner_team] += 1
	
	var winner: = get_winner_team()
	if winner != 0:
		end_match(winner)
	
	rset("rounds_won", rounds_won)
	start_preparation_round()
	emit_signal("round_ended")


func start_preparation_round() -> void:
	get_tree().create_timer(self.preparation_time)\
		.connect("timeout", self, "start_round")
	rpc("start_preparation_round", self.preparation_time)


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


func end_match(winner: int) -> void:
	Console.println(str("[GameState] Match ended winner team = ", winner))
	rpc("end_match")


func _on_RoundTimer_timeout() -> void:
	end_round(2)


func change_min_max_rounds(min_rounds: int, max_rounds: int) -> void:
	if max_rounds > 0:
		self.max_rounds = max_rounds
	if min_rounds > 0:
		min_rounds_to_win_a_match = min_rounds


func set_round_duration(value: float) -> void:
	round_duration = value * 60.0


func get_round_duration() -> float:
	return round_duration / 60.0
