extends Spatial


onready var state_machine: = $StateMachine


remote func cast(action: String, transform: Transform, global_transform: Transform) -> void:	
	if action == "auto_attack":
		state_machine.transition_to("AutoAttack",
		{
			transform = transform,
			global_transform = global_transform
		})


func _on_StateMachine_transitioned(state_name: String, state_msg: Dictionary) -> void:
	if "Cast" in state_name:
		rpc("cast_started", state_msg.cast_time)
	
	if "Execute" in state_name:
		rpc("cast_skill", state_msg.name, state_msg.skill_name, state_msg.transform)
