extends Control


onready var output_box: = $"%Output"
onready var input_box: = $"%Input"
onready var command_handler: = $CommandHandler
onready var command_history: = $CommandHistory


func _ready() -> void:
	input_box.grab_focus()


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_up"):
		goto_command_history(-1)
	if event.is_action_pressed("ui_down"):
		goto_command_history(1)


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
			output_text(str('Failure executing command "', command_word, '", expected ', command.size(), ' parameters'))
			return
		
		for i in range(words.size()):
			if not check_type(words[i], command[i]):
				output_text(str('Failure executing command "', command_word, '", parameter ', (i + 1), ' ("', words[i], '") is of the wrong type'))
				return
		
		var arguments: = []
		for i in range(words.size()):
			arguments.push_back(convert(words[i], command[i]))
		
		output_text(command_handler.callv(command_word, arguments))
		return
	
	output_text(str('Command "', command_word, '" does not exist'))


func output_text(text: String) -> void:
	output_box.text = str(output_box.text, "\n", text)
	output_box.scroll_vertical = output_box.text.split("\n").size()


func _on_Input_text_entered(new_text: String) -> void:
	input_box.clear()
	process_command(new_text)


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
