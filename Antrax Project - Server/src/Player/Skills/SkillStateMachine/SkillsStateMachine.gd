extends StateMachine
class_name SkillsStateMachine


export var player_path: NodePath

onready var player: Player = get_node(player_path)
#onready var player_skills: = Characters.get_skills(player.character)

var player_skills: = {}
var objects_states: ObjectStatesHandler


func _ready() -> void:
	player_skills.merge(Characters.get_skills(player.character))
