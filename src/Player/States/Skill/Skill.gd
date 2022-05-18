extends PlayerState
class_name SkillState
# Parent state for all movement-related states for the Player.
# Holds all of the base movement logic.
# Child states can override this state's functions or change its properties.
# This keeps the logic grouped in one location.


export var velocity: = 20.0
export var damage: = 10


func physics_process(delta: float) -> void:
	pass

func unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ultimate"):
		_state_machine.transition_to("Move/Air", { velocity = velocity, jump_impulse = jump_impulse })
