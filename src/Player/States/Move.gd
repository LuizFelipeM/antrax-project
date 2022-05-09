extends PlayerState
class_name Move
# Parent state for all movement-related states for the Player.
# Holds all of the base movement logic.
# Child states can override this state's functions or change its properties.
# This keeps the logic grouped in one location.


export var max_speed: = 12.0
export var move_speed: = 10.0
export var gravity = -80.0
export var jump_impulse = 25

var velocity: = Vector3.ZERO
var looking_at: = Vector3.ZERO


func _process(delta: float) -> void:
	# Rotation towards mouse position
	var mouse_helper: = MouseHelper.new(get_viewport())
	var mouse_coordinates: = mouse_helper.mouse_coordinates

	looking_at = mouse_coordinates
	skin.move_direction = mouse_coordinates
	player.look_at(mouse_coordinates, Vector3.UP)
	# Fix character look position offsetting a fixed value
	player.rotate_y(PI/2)


func unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("jump"):
		_state_machine.transition_to("Move/Air", { velocity = velocity, jump_impulse = jump_impulse })


func physics_process(delta: float) -> void:
	var move_direction: = get_input_direction()
	
	if move_direction.length() > 1.0:
		move_direction = move_direction.normalized()

	# Movement
	velocity = calculate_velocity(velocity, move_direction, delta)
	velocity = player.move_and_slide(velocity, Vector3.UP)


func enter(msg: Dictionary = {}) -> void:
	player.camera.connect("aim_fired", self, "_on_Camera_aim_fired")


func exit() -> void:
	player.camera.disconnect("aim_fired", self, "_on_Camera_aim_fired")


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

		velocity_new = move_direction * move_speed
		if velocity_new.length() > max_speed:
			velocity_new = velocity_new.normalized() * max_speed
		velocity_new.y = velocity_current.y + gravity * delta

		return velocity_new
