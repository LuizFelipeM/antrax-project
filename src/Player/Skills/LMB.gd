extends Node


export var skill: PackedScene

var player: Player
var cast_point: Position3D

var slice_rate: = 0.35
var slice_cancelation_time: = 0
var _can_slice: = true


func _ready() -> void:
	yield(owner, "ready")
	player = owner
	cast_point = owner.cast_point


func _get_configuration_warning() -> String:
	return "Missing Skill LMB" if not skill else ""


func use() -> void:
	_can_slice = false
	emit_signal("start_cancel", slice_cancelation_time)
	var skill_instance = skill.instance()
	
	skill_instance.set_caller(player)
	cast_point.add_child(skill_instance)
	
	yield(get_tree().create_timer(slice_rate), "timeout")
	_can_slice = true
