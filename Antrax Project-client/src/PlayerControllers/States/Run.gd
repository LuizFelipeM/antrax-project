extends PlayerControllersState
class_name Run

func unhandled_input(event: InputEvent) -> void:
	_parent.unhandled_input(event)


func physics_process(delta: float) -> void:
	_parent.physics_process(delta)
	if player.is_on_floor() or player.is_on_wall():
		if _parent.velocity.length() < 0.001:
			_state_machine.transition_to("Move/Idle")
	else:
		_state_machine.transition_to("Move/Air")



func enter(msg: = {}) -> void:
	# if msg.velocity and msg.looking_at:
	skin.walk_transition_to(PlayerSkin.WalkStates.BACKWARD)
#		if msg.velocity.z > 0.01:
#			skin.walk_transition_to(PlayerSkin.WalkStates.BACKWARD)
#		if msg.velocity.z < -0.01:
#			skin.walk_transition_to(PlayerSkin.WalkStates.FORWARD)
#
#		if msg.velocity.x > 0.01:
#			skin.walk_transition_to(PlayerSkin.WalkStates.LEFT)
#		if msg.velocity.x < -0.01:
#			skin.walk_transition_to(PlayerSkin.WalkStates.RIGHT)
		
	skin.is_moving = true
	_parent.enter()


func exit() -> void:
	skin.is_moving = false
	_parent.exit()
