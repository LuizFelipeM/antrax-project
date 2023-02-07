extends Control


onready var output_box: = $"%Output"
onready var input_box: = $"%Input"
onready var command_handler: = $CommandHandler
onready var command_history: = $CommandHistory
onready var map_view: = $MapView


func _ready() -> void:
	input_box.grab_focus()
	Console.connect("text_updated", self, "_on_text_update")


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_up"):
		goto_command_history(-1)
	if event.is_action_pressed("ui_down"):
		goto_command_history(1)


func _on_Input_text_entered(new_text: String) -> void:
	input_box.clear()
	process_command(new_text)


func _on_text_update(text: String) -> void:
	output_box.text = text
	output_box.scroll_vertical = output_box.text.split("\n").size()


func goto_command_history(offset: int) -> void:
	command_history.current_line += offset
	command_history.current_line = clamp(command_history.current_line, 0, command_history.history.size())
	if command_history.current_line < command_history.history.size() and command_history.history.size() > 0:
		input_box.text = command_history.history[command_history.current_line]


func process_command(text: String) -> void:
	var words = text.split(" ", false)
	words = Array(words)
	
	if words.size() == 0:
		return
	
	command_history.history.append(text)
	var command_word = words.pop_front()
	
	if command_handler.commands.has(command_word):
		var command = command_handler.commands[command_word]
		if words.size() != command.size():
			Console.println(str('Failure executing command "', command_word, '", expected ', command.size(), ' parameters'))
			return
		
		for i in range(words.size()):
			if not check_type(words[i], command[i]):
				Console.println(str('Failure executing command "', command_word, '", parameter ', (i + 1), ' ("', words[i], '") is of the wrong type'))
				return
		
		var arguments: = []
		for i in range(words.size()):
			arguments.push_back(convert(words[i], command[i]))
		
		Console.println(command_handler.callv(command_word, arguments))
		return
	
	Console.println(str('Command "', command_word, '" does not exist'))


func check_type(string: String, type: int) -> bool:
	if type == TYPE_INT:
		return string.is_valid_integer()
	if type == TYPE_REAL:
		return string.is_valid_float()
	if type == TYPE_STRING:
		return true
	if type == TYPE_BOOL:
		return (string == "true" or string == "false")
	return false


func _on_ViewMapButton_pressed() -> void:
	map_view.popup()


func _on_StartMatchButton_pressed() -> void:
	if Network.ready_players.size() < Network.players.size():
		Console.println("[Console] Players not ready")
	
	Network.start_match()
	Console.println("[Command] Match started")
