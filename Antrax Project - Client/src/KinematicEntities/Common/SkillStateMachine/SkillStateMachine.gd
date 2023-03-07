extends Node


export var player_path: NodePath

onready var player: = get_node(player_path)


func _ready() -> void:
	for skill in get_children():
		skill.player = player
