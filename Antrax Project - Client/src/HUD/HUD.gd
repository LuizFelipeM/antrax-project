extends Control


onready var team_1_rounds: = $HBoxContainer/Team1Rounds
onready var team_2_rounds: = $HBoxContainer/Team2Rounds


func _process(delta: float) -> void:
	if GameState.rounds_won[1] != int(team_1_rounds.text):
		team_1_rounds.text = str(GameState.rounds_won[1])
	
	if GameState.rounds_won[2] != int(team_2_rounds.text):
		team_2_rounds.text = str(GameState.rounds_won[2])
