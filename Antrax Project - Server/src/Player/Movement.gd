extends Node


onready var player: KinematicBody = owner


remote func update(transform: Transform) -> void:
	player.global_transform = transform
	rpc_unreliable("update", transform)
