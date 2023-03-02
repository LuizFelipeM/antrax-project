extends Node


signal round_restarted()

var max_rounds: = 5
var min_rounds_to_win_a_match: = 3
var rounds_won: = { 1: 0, 2: 0 }


func change_min_max_rounds(min_rounds: int, max_rounds: int) -> void:
	if max_rounds > 0:
		self.max_rounds = max_rounds
	if min_rounds > 0:
		min_rounds_to_win_a_match = min_rounds


func round_win(team: int) -> void:
	if team == 1 or team == 2:
		rounds_won[team] += 1
	
	var winner: = get_winner_team()
	if winner != 0:
		end_match(winner)
	
	rset("rounds_won", rounds_won)
	emit_signal("round_restarted")


func reset_rounds() -> void:
	rounds_won = { 1: 0, 2: 0 }
	rset("rounds_won", rounds_won)


func restart_round() -> void:
	emit_signal("round_restarted")


func get_winner_team() -> int:
	var winner_team: int = 0
	for team in rounds_won.keys():
		if rounds_won[team] > min_rounds_to_win_a_match:
			winner_team = team
			break
	return winner_team


func end_match(winner: int) -> void:
#	Implement the win/lose call to both teams
	pass
