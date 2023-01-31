extends StateMachine
class_name SkillsStateMachine


var player: Player
var player_skills: Dictionary


func _ready() -> void:
	yield(owner, "ready")
	player = owner
	player_skills = Skills.get_skills(player.character)


func transition_to(target_state_path: String, msg: Dictionary = {}) -> void:
	if not has_node(target_state_path):
		return
	
	state.exit()
	
	state = get_node(target_state_path)
	state.enter(msg)
	
	emit_signal("transitioned", state.name, state.on_transitioned_msg())
	
	state.execute()
