extends Node


export var Skill_lmb: PackedScene
export var Skill_rmb: PackedScene
export var Skill_space: PackedScene
export var Skill_q: PackedScene
export var Skill_r: PackedScene

var cast_point: Position3D
var player: Player

var fire_rate: = 0.4
var _can_fire: = true

var slice_rate: = 0.25
var _can_slice: = true


func _get_configuration_warning() -> String:
	return "Missing Skill LMB" if not Skill_lmb else ""
	return "Missing Skill RMB" if not Skill_rmb else ""


func _ready() -> void:
	yield(owner, "ready")
	player = owner
	cast_point = owner.cast_point


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("skill_lmb") and _can_slice:
		_skill_lmb()
	if event.is_action_pressed("skill_rmb") and _can_fire:
		_skill_rmb()
	if event.is_action_pressed("skill_space"):
		pass
	if event.is_action_pressed("skill_q"):
		pass
	if event.is_action_pressed("skill_r"):
		pass


func _skill_lmb() -> void:
	_can_slice = false
	var skill_instance = Skill_lmb.instance()
	
	skill_instance.set_caller(player)
	cast_point.add_child(skill_instance)
	
	yield(get_tree().create_timer(slice_rate), "timeout")
	_can_slice = true


func _skill_rmb() -> void:
	_can_fire = false
	var skill_instance = Skill_rmb.instance()
	player.get_parent().add_child(skill_instance)
	
	skill_instance.set_caller(player)
	skill_instance.transform = cast_point.global_transform
	skill_instance.velocity = -skill_instance.transform.basis.z
	
	yield(get_tree().create_timer(fire_rate), "timeout")
	_can_fire = true
