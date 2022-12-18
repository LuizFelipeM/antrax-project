extends Node


const BULLET: = preload("res://src/Skills/Bullet/Bullet.tscn")

onready var player: KinematicBody = owner


remote func cast(action: String, cast_point: Transform) -> void:
	if action == "auto_attack":
		var bullet: = BULLET.instance()
		bullet.transform = cast_point
		bullet.velocity = -cast_point.basis.z
		get_tree().get_root().add_child(bullet)
