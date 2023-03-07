extends Popup


onready var team_1_player_list: = $PanelContainer/CenterContainer/VBoxContainer/Teams/Team1/PlayersList
onready var team_2_player_list: = $PanelContainer/CenterContainer/VBoxContainer/Teams/Team2/PlayersList

onready var ready_button: = $"%ReadyButton"
onready var select_character_button: = $"%SelectCharacterButton"
onready var team_1_enter_button: = $PanelContainer/CenterContainer/VBoxContainer/Teams/Team1/HBoxContainer/EnterButton
onready var team_2_enter_button: = $PanelContainer/CenterContainer/VBoxContainer/Teams/Team2/HBoxContainer/EnterButton


func _ready() -> void:
	GameState.connect("players_updated", self, "_on_players_updated")
	Network.connect("successfuly_connected_to_server", self, "_on_connected_to_server")
	team_1_player_list.clear()
	team_2_player_list.clear()


func _on_connected_to_server() -> void:
	var default_character: String = Characters.types.keys()[Characters.types.Ranged]
	GameState.update_player_data({ character = default_character })


func _on_players_updated() -> void:
	team_1_player_list.clear()
	team_2_player_list.clear()
	for id in GameState.players.keys():
		var player: Dictionary = GameState.players[id]
		var player_list: = team_1_player_list if player.team == 1 else team_2_player_list
		player_list.add_item(player.name, null, false)


func _on_ReadyButton_toggled(button_pressed: bool) -> void:
	team_1_enter_button.disabled = button_pressed
	team_2_enter_button.disabled = button_pressed
	select_character_button.disabled = button_pressed
	ready_button.text = "Cancelar" if button_pressed else "Pronto"
	GameState.update_player_data({ ready = button_pressed })


func _on_Team1EnterButton_pressed() -> void:
	change_team(1)


func _on_Team2EnterButton_pressed() -> void:
	change_team(2)


func _on_SelectCharacterButton_item_selected(index: int) -> void:
	var selected_character: String = Characters.types.keys()[index]
	GameState.update_player_data({ character = selected_character })


func change_team(team: int) -> void:
	enable_or_disable_teams(team)
	GameState.update_player_data({ team = team })


func enable_or_disable_teams(team: int) -> void:
	team_1_enter_button.disabled = team == 1
	team_2_enter_button.disabled = team == 2
