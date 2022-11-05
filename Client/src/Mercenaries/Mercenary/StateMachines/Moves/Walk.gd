extends MercenaryState
class_name Walk


func unhandled_input(event: InputEvent) -> void:
	_parent.unhandled_input(event)


func physics_process(delta: float) -> void:
	_parent.physics_process(delta)
	if player.is_on_floor() or player.is_on_wall():
		if _parent.velocity.length() < 0.001:
			_state_machine.transition_to("Moves/Idle")



func enter(msg: = {}) -> void:
	skin_mesh.moves_transition(SkinMesh.MovesStates.WALK)
	skin_mesh.is_moving = true
	_parent.enter()


func exit() -> void:
	skin_mesh.is_moving = false
	_parent.exit()
