extends Node


onready var objective_start: Position3D = $Map/ObjectiveStart


func _ready() -> void:
	GameState.connect("match_started", self, "_on_round_started")
	GameState.connect("round_started", self, "_on_round_started")


func _on_round_started() -> void:
	var bomb: = get_node_or_null("Bomb")
	if bomb != null:
		bomb.global_transform = objective_start.global_transform
