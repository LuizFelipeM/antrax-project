extends KinematicEntity
class_name PuppetPlayer


onready var player_name: = $Name


func _ready() -> void:
	_set_player_name()
	_set_layer()
	
	if visible:
		hide()


func _set_player_name() -> void:
	player_name.text = Network.players[int(name)].playerName


func _set_layer() -> void:
	var team = Teams.PROPS.TEAM_1 if is_in_group(Teams.PROPS.TEAM_1.name) else Teams.PROPS.TEAM_2
	set_collision_layer_bit(team.collision_layer, true)
