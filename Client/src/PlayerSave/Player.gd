tool
class_name PlayerSave
extends KinematicBody


onready var status: = $Status

onready var camera: IsometricCamera = $IsometricCamera
onready var state_machine: StateMachine = $StateMachine
onready var skin: Dummy = $Dummy
onready var cast_point: = $Dummy/CastPoint


func _get_configuration_warning() -> String:
	return "Missing camera node" if not camera else ""


func _on_Skill_energy_received(new_energy: float):
	status.energy.current += new_energy


func _on_Status_health_depleated():
	queue_free()


func handle_hit(damage: float) -> void:
	status.health.current -= damage
