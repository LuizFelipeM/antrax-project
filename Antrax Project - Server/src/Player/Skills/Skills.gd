extends Spatial


onready var player: Player = owner
onready var state_machine: SkillsStateMachine = $StateMachine
onready var objects_states_handler: = ObjectStatesHandler.new(self)


func _ready() -> void:
	state_machine.objects_states = objects_states_handler


func _physics_process(delta: float) -> void:
	if objects_states_handler.can_process():
		var states: = objects_states_handler.process()
		rpc_unreliable("update", states)


remote func cast(action: String) -> void:
	if player.is_stuned or player.is_silenced: return
	
	if action == "Throw":
		var bomb: RigidBody = player.hold_point.get_node_or_null("Bomb")
		if bomb != null:
			bomb.throw(-global_transform.basis.z)
	elif action == "Cancel" or state_machine.state.name == "Idle":
		state_machine.transition_to(action)
