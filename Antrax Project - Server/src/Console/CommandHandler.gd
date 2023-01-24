extends Node
class_name CommandHandler


const commands: = {
	disconnect_player = [TYPE_INT],
	get_all_players = [],
	start_match = [],
	reload_skills = []
}


func disconnect_player(id: int) -> String:
	Network.disconnect_player(id)
	return str("[Command] Player ", id, " disconnected")


func get_all_players() -> String:
	var players: = []
	for id in Network.players.keys():
		players.push_back(str("ID: ", id, " Name: ", Network.players[id].playerName))
	return str("[Command] ", ", ".join(players))


func start_match() -> String:
	if Network.ready_players.size() < Network.players.size():
		return "[Command] Players not ready"
	
	Network.start_match()
	return str("[Command] Match started")


func reload_skills() -> String:
	Skills.reload_attributes()
	return str("[Command] Reloaded skill attributes")
