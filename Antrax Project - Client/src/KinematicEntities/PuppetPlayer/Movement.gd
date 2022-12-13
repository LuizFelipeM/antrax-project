extends Movement


onready var player: = owner # KinematicEntity cyclic reference error in GDscript 1.0


sync func update(transform: Transform) -> void:
	player.global_transform = transform
