tool
class_name Player
extends KinematicBody
# Helper class for the Player scene's scripts to be able to have access to the
# camera and its orientation.


export var skill: PackedScene

onready var camera: IsometricCamera = $IsometricCamera
onready var skin: Dummy = $Dummy
onready var state_machine: StateMachine = $StateMachine

onready var cast_point: = $Dummy/CastPoint

var fire_rate: = 0.5
var _can_fire: = true


func _get_configuration_warning() -> String:
	return "Missing camera node" if not camera else ""
	
	
func _physics_process(delta: float) -> void:
	_skill_loop()
	
	
func _skill_loop() -> void:
	if Input.is_action_pressed("skill_rmb") and _can_fire:
		_can_fire = false
		var skill_instance = skill.instance()
		get_parent().add_child(skill_instance)
		
		skill_instance.transform = cast_point.global_transform
		skill_instance.velocity = -skill_instance.transform.basis.z * skill_instance.projectile_speed
		
		yield(get_tree().create_timer(fire_rate), "timeout")
		_can_fire = true
