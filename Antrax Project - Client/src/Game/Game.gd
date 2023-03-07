extends Node


func _ready() -> void:
	GameState.connect("match_started", self, "_on_match_started")
	GameState.connect("match_ended", self, "_on_match_ended")


func _on_match_started() -> void:
	for child in get_children():
		if child.has_method("show"):
			child.show()


func _on_match_ended() -> void:
	for child in get_children():
		if child.has_method("hide"):
			child.hide()
