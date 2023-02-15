extends Movement


export var max_speed: = 12.0
export var move_speed: = 10.0
export var gravity = -100.0
export var jump_impulse = 25

var velocity: = Vector3.ZERO


func _physics_process(delta: float) -> void:
	var move_direction: = get_input_direction()
	
	if move_direction.length() > 1.0:
		move_direction = move_direction.normalized()

	# Movement
#	velocity = calculate_velocity(velocity, move_direction, delta)
#	velocity = player.move_and_slide(velocity, Vector3.UP)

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
			R = player.rotation_degrees
		}
	)


static func get_input_direction() -> Vector3:
	return Vector3(
			Input.get_action_strength("move_back") - Input.get_action_strength("move_front"),
			0,
			Input.get_action_strength("move_left") - Input.get_action_strength("move_right")
		)


#func calculate_velocity(
#		velocity_current: Vector3,
#		move_direction: Vector3,
#		delta: float
#	) -> Vector3:
#		var velocity_new: = velocity_current
#
#		velocity_new = move_direction * move_speed
#		if velocity_new.length() > max_speed:
#			velocity_new = velocity_new.normalized() * max_speed
#		velocity_new.y = velocity_current.y + gravity * delta
#
#		return velocity_new
