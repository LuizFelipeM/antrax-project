extends Spatial


onready var state_machine: SkillsStateMachine = $StateMachine


remote func cast(action: String) -> void:
	if action == "Cancel" or state_machine.state.name == "Idle":
		state_machine.transition_to(action)
