extends SkillState


func _ready() -> void:
	yield(state_machine, "ready")
	state_machine.connect("transitioned", self, "_on_StateMachine_transitioned")


func _on_StateMachine_transitioned(state_name: String, state_msg: = {}) -> void:
	if state_name == name:
		state_machine.transition_to("Idle")
