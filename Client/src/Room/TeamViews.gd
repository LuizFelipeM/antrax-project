extends CenterContainer


onready var team_button: = $VBoxContainer/TeamButton


func _ready() -> void:
	team_button.add_item("Time 1", Teams.ONE)
	team_button.add_item("Time 2", Teams.TWO)


func _on_TeamButton_item_selected(team: int) -> void:
	Network.remote_client.change_team(team)


func _on_ReadyButton_toggled(button_pressed: bool) -> void:
	Network.remote_client.ready_to_play(button_pressed)
