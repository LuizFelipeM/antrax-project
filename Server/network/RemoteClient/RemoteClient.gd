extends Node


var current_team: = Teams.ONE
var is_ready: = false
var _id: int setget set_id


func set_id(id: int) -> void:
	_id = id


remote func change_team(team: int) -> void:
	current_team = team
	add_to_group("team_" + str(team))
	
	var group_name: = "team_" + str(Teams.ONE if team == Teams.TWO else Teams.TWO)
	if is_in_group(group_name):
		remove_from_group(group_name)


remote func ready_to_play(_is_ready: bool) -> void:
	is_ready = _is_ready
