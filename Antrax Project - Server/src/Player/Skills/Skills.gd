extends Spatial


onready var state_machine: = $StateMachine


remote func cast(action: String) -> void:
	if action == "auto_attack":
		state_machine.transition_to("AutoAttack",
		{
			transform = transform,
			global_transform = global_transform
		})
