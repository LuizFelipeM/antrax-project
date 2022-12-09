extends Control


var main: = preload("res://src/Main/Main.tscn")

onready var player_name: = $PanelContainer/CenterContainer/VBoxContainer/GridContainer/NameInput
onready var selected_IP: = $PanelContainer/CenterContainer/VBoxContainer/GridContainer/IPInput
onready var selected_port: = $PanelContainer/CenterContainer/VBoxContainer/GridContainer/PortInput
onready var waiting_room: = $WaitingRoom


func _ready() -> void:
	Network.connect("successfuly_connected_to_server", self, "_on_successfuly_connected_to_server")
	Network.connect("match_started", self, "_on_match_started")
	player_name.text = Save.data.playerName
	selected_IP.text = Network.selected_IP
	selected_port.text = str(Network.selected_port)


func _on_successfuly_connected_to_server() -> void:
	waiting_room.popup()


func _on_Join_pressed() -> void:
	Network.selected_IP = selected_IP.text
	Network.selected_port = int(selected_port.text)
	Network.connect_to_server()
	Save.save_game()


func _on_NameInput_text_changed(new_text: String) -> void:
	Save.data.playerName = new_text


func _on_match_started() -> void:
	var instance: = main.instance()
	get_tree().get_root().add_child(instance)
	NodeHelper.safe_queue_free(self)
