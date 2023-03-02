extends Node


onready var bomb: = $Bomb
onready var objective_start: Position3D = $Map/ObjectiveStart


func _ready() -> void:
	Network.connect("match_started", self, "_on_round_started")
	GameState.connect("round_restarted", self, "_on_round_started")


func _on_round_started() -> void:
	bomb.global_transform = objective_start.global_transform
