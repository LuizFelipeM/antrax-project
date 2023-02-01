extends Execute


sync func get_transforms() -> void:
	rpc_id(
		NetworkedMultiplayerENet.TARGET_PEER_SERVER,
		"transforms_callback",
		player._skin.cast_point.transform,
		player._skin.cast_point.global_transform
	)
