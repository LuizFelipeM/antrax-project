extends StateMachine
class_name SkillsStateMachine


var player: Player
var player_skills: Dictionary


func _ready() -> void:
	yield(owner, "ready")
	player = owner
	player_skills = Skills.get_skills(player.character)
