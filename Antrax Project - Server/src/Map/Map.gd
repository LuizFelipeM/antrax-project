extends Spatial


onready var preparation_room_team_1: = $Team1Spawn/PreparationRoom
onready var preparation_room_team_2: = $Team2Spawn/PreparationRoom


func _ready() -> void:
	GameState.connect("round_started", self, "_on_round_started")
	GameState.connect("round_ended", self, "_on_round_ended")


func _on_round_started() -> void:
	preparation_room_team_1.use_collision = false
	preparation_room_team_2.use_collision = false


func _on_round_ended() -> void:
	preparation_room_team_1.use_collision = true
	preparation_room_team_2.use_collision = true
