extends Node


const BOMB: = preload("res://src/Bomb/Bomb.tscn")

onready var mouse: = $Mouse
onready var store: = $Store


func _ready() -> void:
	GameState.connect("match_started", self, "_on_match_started")
	GameState.connect("match_ended", self, "_on_match_ended")
#	store.connect("visibility_changed", self, "")


func _on_match_started() -> void:
	for child in get_children():
		if child.has_method("show") and not child.visible and not child is Popup:
			child.show()


func _on_match_ended() -> void:
	for child in get_children():
		if child.has_method("hide") and child.visible:
			child.hide()


sync func spawn_bomb() -> void:
	var instance: Spatial = BOMB.instance()
	add_child(instance)
