extends Spatial


onready var state_machine: = $StateMachine


remote func cast(action: String) -> void:
	state_machine.transition_to(action,
	{
		transform = transform,
		global_transform = global_transform
	})
