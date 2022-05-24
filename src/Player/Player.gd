tool
class_name Player
extends KinematicBody

signal health_changed(health)
signal energy_changed(energy)

onready var camera: IsometricCamera = $IsometricCamera
onready var state_machine: StateMachine = $StateMachine
onready var skin: Dummy = $Dummy

onready var cast_point: = $Dummy/CastPoint

export var Skill_lmb: PackedScene
export var Skill_rmb: PackedScene
export var Skill_space: PackedScene
export var Skill_q: PackedScene
export var Skill_r: PackedScene

var fire_rate: = 0.3
var _can_fire: = true

var slice_rate: = 1
var _can_slice: = true

var _energy: = 0


func _get_configuration_warning() -> String:
	return "Missing camera node" if not camera else ""
	
	
func _input(event: InputEvent) -> void:
	if _can_fire:
		if event.is_action_pressed("skill_lmb"):
			_skill_lmb()
		if event.is_action_pressed("skill_rmb"):
			_skill_rmb()
		if event.is_action_pressed("skill_space"):
			pass
		if event.is_action_pressed("skill_q"):
			pass
		if event.is_action_pressed("skill_r"):
			pass


func handle_energy(energy: float) -> void:
	if _energy < 100:
		_energy += energy
		emit_signal("energy_changed", _energy)


func _skill_lmb() -> void:
	_can_slice = false
	var skill_instance = Skill_lmb.instance()
	skill_instance.transform = cast_point.global_transform
	add_child(skill_instance)
	
	yield(get_tree().create_timer(slice_rate), "timeout")
	_can_slice = true


func _skill_rmb() -> void:
	_can_fire = false
	var skill_instance = Skill_rmb.instance()
	get_parent().add_child(skill_instance)
	
	skill_instance.set_caller(self)
	skill_instance.transform = cast_point.global_transform
	skill_instance.velocity = -skill_instance.transform.basis.z
	
	yield(get_tree().create_timer(fire_rate), "timeout")
	_can_fire = true
