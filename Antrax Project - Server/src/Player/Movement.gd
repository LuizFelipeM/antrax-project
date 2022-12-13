extends Node


remote func update(transform: Transform) -> void:
	rpc_unreliable("update", transform)
