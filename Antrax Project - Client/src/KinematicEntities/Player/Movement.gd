extends Movement


func _physics_process(delta: float) -> void:
	var move_direction: = get_input_direction()
	
	if move_direction.length() > 1.0:
		move_direction = move_direction.normalized()

	# Rotation
	var mouse_coordinates: = Mouse.get_global_position()
	mouse_coordinates.y = player.global_transform.origin.y

	player._skin.move_direction = mouse_coordinates
	player.look_at(mouse_coordinates, Vector3.UP)
	
	rpc_unreliable_id(
		NetworkedMultiplayerENet.TARGET_PEER_SERVER,
		"update",
		{
			T = OS.get_system_time_msecs(),
			M = move_direction,
			R = player.global_transform.basis.get_rotation_quat() # corrigir
		}
	)


static func get_input_direction() -> Vector3:
	return Vector3(
			Input.get_action_strength("move_back") - Input.get_action_strength("move_front"),
			0,
			Input.get_action_strength("move_left") - Input.get_action_strength("move_right")
		)
