extends Node


const SAVEGAME_PATH: = "user://Savegame.json"

var data: = {}


func _ready() -> void:
	get_data()


func get_data() -> Dictionary:
	var file: = File.new()
	
	if not file.file_exists(SAVEGAME_PATH):
		data = { playerName = "Undefined", playerTeam = 1 }
		save_game()
	
	file.open(SAVEGAME_PATH, File.READ)
	var content: = file.get_as_text()
	data = parse_json(content)
	file.close()
	
	return data


func save_game() -> void:
	var file: = File.new()
	file.open(SAVEGAME_PATH, File.WRITE)
	file.store_line(to_json(data))
