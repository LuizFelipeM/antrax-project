extends Node


export var skill: PackedScene

var player: Player
var cast_point: Position3D

var drop_rate: = 8
var drop_cancelation_time: = 2
var _can_drop: = true


func _ready() -> void:
	yield(owner, "ready")
	player = owner
	cast_point = owner.cast_point


func _get_configuration_warning() -> String:
	return "Missing Skill LMB" if not skill else ""


func use() -> void:
	_can_drop = false
	emit_signal("start_cancel", drop_cancelation_time)
	var skill_instance = skill.instance()
	player.get_parent().add_child(skill_instance)
	
	skill_instance.set_caller(player)
	skill_instance.global_transform.origin = Mouse.global_position
	
	yield(get_tree().create_timer(drop_rate), "timeout")
	_can_drop = true
