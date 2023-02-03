extends Node


export var player_path: NodePath

onready var auto_attack: = $AutoAttack
onready var skill_1: = $Skill1
onready var skill_2: = $Skill2
onready var skill_3: = $Skill3
onready var skill_4: = $Skill4
onready var skill_5: = $Skill5


func _ready() -> void:
	var player: = get_node(player_path)
	yield(player, "ready")
	auto_attack.player = player
	skill_1.player = player
	skill_2.player = player
	skill_3.player = player
	skill_4.player = player
	skill_5.player = player
