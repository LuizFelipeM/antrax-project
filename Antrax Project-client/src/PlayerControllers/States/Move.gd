extends PlayerControllersState
class_name Move
# Parent state for all movement-related states for the Player.
# Holds all of the base movement logic.
# Child states can override this state's functions or change its properties.
# This keeps the logic grouped in one location.


export var max_speed: = 12.0
export var move_speed: = 10.0
export var gravity = -100.0
export var jump_impulse = 25

var slow: = 0.0 setget set_slow
var velocity: = Vector3.ZERO
var looking_at: = Vector3.ZERO


func physics_process(delta: float) -> void:
	var move_direction: = get_input_direction()
	
	if move_direction.length() > 1.0:
		move_direction = move_direction.normalized()

	# Movement
	velocity = calculate_velocity(velocity, move_direction, delta)
	velocity = player.move_and_slide(velocity, Vector3.UP)

	# Rotation
	var mouse_coordinates: = Mouse.global_position
	mouse_coordinates.y = player.global_transform.origin.y

	skin.move_direction = mouse_coordinates
	player.look_at(mouse_coordinates, Vector3.UP)


#func unhandled_input(event: InputEvent) -> void:
#	if event.is_action_pressed("skill_space"):
#		_state_machine.transition_to("Move/Air", { velocity = velocity, jump_impulse = jump_impulse })


func enter(msg: Dictionary = {}) -> void:
#	player.camera.connect("aim_fired", self, "_on_Camera_aim_fired")
	pass


func exit() -> void:
#	player.camera.disconnect("aim_fired", self, "_on_Camera_aim_fired")
	pass


# Callback to transition to the optional Zip state
# It only works if the Zip state node exists.
# It is intended to work via signals
func _on_Camera_aim_fired(target_vector: Vector3) -> void:
	_state_machine.transition_to("Move/Zip", { target = target_vector })


static func get_input_direction() -> Vector3:
	return Vector3(
			Input.get_action_strength("move_back") - Input.get_action_strength("move_front"),
			0,
			Input.get_action_strength("move_left") - Input.get_action_strength("move_right")
		)


func calculate_velocity(
		velocity_current: Vector3,
		move_direction: Vector3,
		delta: float
	) -> Vector3:
		var velocity_new: = velocity_current

		velocity_new = move_direction * (move_speed * _get_slow_value())
		if velocity_new.length() > max_speed:
			velocity_new = velocity_new.normalized() * max_speed
		velocity_new.y = velocity_current.y + gravity * delta

		return velocity_new


func _get_slow_value() -> float:
	return 1 - slow


func set_slow(value: float) -> void:
	assert(value <= 1 and value >= 0, "Slow must be from 0 to 1")
	slow = value
