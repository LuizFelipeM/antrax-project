extends MercenaryState
class_name Idle
# State for when there is no movement input.


func unhandled_input(event: InputEvent) -> void:
	_parent.unhandled_input(event)


func physics_process(delta: float) -> void:
	_parent.physics_process(delta)
	if player.is_on_floor() and _parent.velocity.length() > 0.01:
		_state_machine.transition_to(
			"Moves/Walk",
			{ velocity = _parent.velocity, looking_at = _parent.looking_at }
		)


func enter(msg: Dictionary = {}) -> void:
	_parent.velocity = Vector3.ZERO
	skin_mesh.moves_transition(SkinMesh.MovesStates.IDLE)
	_parent.enter()


func exit() -> void:
	_parent.exit()
