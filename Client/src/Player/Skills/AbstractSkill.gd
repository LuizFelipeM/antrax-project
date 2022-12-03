tool
extends Node
class_name AbstractSkill


export var cooldown: = 0.0
export var cancelation_time: = 0.0
export var skill: PackedScene

onready var cooldown_timer: Timer = $Cooldown

var player: Player
var cast_point: Position3D


func _ready() -> void:
	yield(owner, "ready")
	player = owner
	cast_point = owner.cast_point


func _get_configuration_warning() -> String:
	return "Missing Skill" if not skill else ""


func invoke(skill_handler: Node) -> void:
	if cooldown_timer.is_stopped():
		cooldown_timer.start(cooldown)
		_process_skill(skill_handler)


func _process_skill(skill_handler: Node) -> void:
	pass
