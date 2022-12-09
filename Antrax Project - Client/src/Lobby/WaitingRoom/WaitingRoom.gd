extends Popup


onready var team_1_player_list: = $PanelContainer/CenterContainer/VBoxContainer/Teams/Team1/PlayersList
onready var team_2_player_list: = $PanelContainer/CenterContainer/VBoxContainer/Teams/Team2/PlayersList
onready var ready_button: = $PanelContainer/CenterContainer/VBoxContainer/Buttons/ReadyButton
onready var team_1_enter_button: = $PanelContainer/CenterContainer/VBoxContainer/Teams/Team1/HBoxContainer/EnterButton
onready var team_2_enter_button: = $PanelContainer/CenterContainer/VBoxContainer/Teams/Team2/HBoxContainer/EnterButton


func _ready() -> void:
	Network.connect("players_info_updated", self, "_on_players_info_updated")
	team_1_player_list.clear()
	team_2_player_list.clear()


func _on_players_info_updated(players: Dictionary) -> void:
	team_1_player_list.clear()
	team_2_player_list.clear()
	for id in players.keys():
		var player = players[id]
		var player_list: = team_1_player_list if player.playerTeam == 1 else team_2_player_list
		enable_or_disable_teams(Save.data.playerTeam)
		player_list.add_item(player.playerName, null, false)


func _on_ReadyButton_pressed() -> void:
	if ready_button.pressed:
		ready_button.disabled = true
		team_1_enter_button.disabled = true
		team_2_enter_button.disabled = true
		Network.start_game()


func _on_Team1EnterButton_pressed() -> void:
	change_team(1)


func _on_Team2EnterButton_pressed() -> void:
	change_team(2)


func change_team(team: int) -> void:
	enable_or_disable_teams(team)
	Save.data.playerTeam = team
	Save.save_game()
	Network.update_own_info()


func enable_or_disable_teams(team: int) -> void:
	team_1_enter_button.disabled = team == 1
	team_2_enter_button.disabled = team == 2
