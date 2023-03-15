extends Node


onready var player: KinematicBody = owner
#onready var move_speed: float = Characters.get_attributes(player.character).MoveSpeed

#var max_speed: = 12.0
var gravity: = -100.0
var velocity: = Vector3.ZERO
#var slow: = 0.0 # Fix later with the buff/debuff system rework


remote func update(states: Dictionary) -> void:
	player.input_object_states.states = states


func _physics_process(delta: float) -> void:
	if player.input_object_states.states.has("M"):
		velocity = calculate_velocity(delta, velocity, player.input_object_states.states.M)
		velocity = player.move_and_slide(velocity, Vector3.UP)
	
	if player.input_object_states.states.has("R"):
		player.global_transform.basis = Basis(player.input_object_states.states.R)
	
	player.object_states.states = {
		M = player.global_transform.origin,
		R = player.global_transform.basis.get_rotation_quat()
	}


func calculate_velocity(delta: float, current_velocity: Vector3, move_direction: Vector3) -> Vector3:
	var new_velocity: = current_velocity

#	new_velocity = move_direction * move_speed * (1 - slow)
	new_velocity = move_direction * player.stats.move_speed.value
#		if velocity_new.length() > max_speed:
#			velocity_new = velocity_new.normalized() * max_speed
	new_velocity.y = current_velocity.y + gravity * delta

	return new_velocity
