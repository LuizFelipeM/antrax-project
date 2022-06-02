extends Node


var info_messages: String setget info
var error_messages: String setget error


func info(message) -> void:
	info_messages += "\n" + str(message) # + " stack: " + str(get_stack())


func error(message) -> void:
	info_messages += "\n" + str(message) # + " stack: " + str(get_stack())
