extends Control


onready var team_1_rounds: = $"%Team1Rounds"
onready var team_2_rounds: = $"%Team2Rounds"
onready var timer_label: = $"%TimerLabel"
onready var player_id_label: = $"%PlayerId"
onready var timer: = $"%TimerLabel/Timer"


func _ready() -> void:
	GameState.connect("round_started", self, "start_timer")
	GameState.connect("preparation_round_started", self, "start_timer")


func _process(delta: float) -> void:
	if GameState.rounds_won[1] != int(team_1_rounds.text):
		team_1_rounds.text = str(GameState.rounds_won[1])
	
	if GameState.rounds_won[2] != int(team_2_rounds.text):
		team_2_rounds.text = str(GameState.rounds_won[2])
	
	if Network.own_player_id != int(player_id_label.text):
		player_id_label.text = str(Network.own_player_id)
	
	if not timer.is_stopped():
		timer_label.text = time_to_minutes_and_secs(timer.time_left)


func time_to_minutes_and_secs(time : float) -> String:
	var t: = time
	var mins = int(t) / 60
	t -= mins * 60
	var secs = int(t)
	return str("%0*d" % [2, mins]) + ":" + str("%0*d" % [2, secs])


func start_timer(duration: float) -> void:
	timer.start(duration)
