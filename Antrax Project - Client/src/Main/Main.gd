extends Node


const GAME: = preload("res://src/Game/Game.tscn")


func _ready() -> void:
	Network.connect("match_started", self, "_on_match_started")


func _on_match_started() -> void:
	var game: = GAME.instance()
	add_child(game)
