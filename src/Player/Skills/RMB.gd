extends Node


export var skill: PackedScene

var player: Player
var cast_point: Position3D

var fire_rate: = 4
var fire_cancelation_time: = 1
var _can_fire: = true


func _ready() -> void:
	yield(owner, "ready")
	player = owner
	cast_point = owner.cast_point


func _get_configuration_warning() -> String:
	return "Missing Skill LMB" if not skill else ""


func use() -> void:
	_can_fire = false
	emit_signal("start_cancel", fire_cancelation_time)
	var skill_instance = skill.instance()
	player.get_parent().add_child(skill_instance)
	
	skill_instance.set_caller(player)
	skill_instance.transform = cast_point.global_transform
	skill_instance.velocity = -skill_instance.transform.basis.z
	
	yield(get_tree().create_timer(fire_rate), "timeout")
	_can_fire = true
