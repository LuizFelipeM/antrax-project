extends Node


onready var player: KinematicBody = owner
onready var move_speed: float = Characters.get_attributes(player.character).MoveSpeed

#var max_speed: = 12.0
var gravity = -100.0
var velocity: = Vector3.ZERO


remote func update(state: Dictionary) -> void:
	GameState.set_state(self, state)


func physics_process(delta: float, state: = {}) -> Vector3:
	velocity = calculate_velocity(velocity, state.M)
	velocity = player.move_and_slide(velocity, Vector3.UP)
	player.rotation_degrees = state.R
	return player.global_transform.origin


func calculate_velocity(velocity_current: Vector3, move_direction: Vector3) -> Vector3:
	var velocity_new: = velocity_current

	velocity_new = move_direction * move_speed
#		if velocity_new.length() > max_speed:
#			velocity_new = velocity_new.normalized() * max_speed
	velocity_new.y = velocity_current.y + gravity # * delta

	return velocity_new
