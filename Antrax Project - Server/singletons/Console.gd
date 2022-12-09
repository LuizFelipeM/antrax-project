extends Node


signal text_updated(text)

var text: = ""


func println(new_line: String) -> void:
	text = str(text, "\n", new_line)
	emit_signal("text_updated", text)
