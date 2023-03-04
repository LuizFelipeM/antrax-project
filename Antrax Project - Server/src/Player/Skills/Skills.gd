extends Spatial


onready var state_machine: SkillsStateMachine = $StateMachine
onready var objects_states_handler: = ObjectStatesHandler.new(self)


func _ready() -> void:
	state_machine.objects_states = objects_states_handler


func _physics_process(delta: float) -> void:
	if objects_states_handler.can_process():
		var states: = objects_states_handler.process()
		rpc_unreliable("update", states)


remote func cast(action: String) -> void:
	if action == "Cancel" or state_machine.state.name == "Idle":
		state_machine.transition_to(action)
