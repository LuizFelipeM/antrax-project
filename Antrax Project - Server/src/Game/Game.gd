extends Node


const BOMB: = preload("res://src/Bombs/WorldBomb/Bomb.tscn")

onready var objective_start: Position3D = $Map/ObjectiveStart


func _ready() -> void:
	GameState.connect("match_started", self, "_on_round_started")
	GameState.connect("round_started", self, "_on_round_started")


func _on_round_started() -> void:
	var bomb: = get_node_or_null("Bomb")
	if bomb != null:
		bomb.global_transform = objective_start.global_transform


func spawn_bomb() -> void:
	rpc("spawn_bomb")
	var instance: RigidBody = BOMB.instance()
	instance.global_transform = objective_start.global_transform
	add_child(instance)
