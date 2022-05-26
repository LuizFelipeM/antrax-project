tool
class_name Player
extends KinematicBody


onready var status: = $Status

onready var camera: IsometricCamera = $IsometricCamera
onready var state_machine: StateMachine = $StateMachine
onready var skin: Dummy = $Dummy
onready var cast_point: = $Dummy/CastPoint

var _energy: = 0


func _get_configuration_warning() -> String:
	return "Missing camera node" if not camera else ""


func handle_energy(energy: float) -> void:
	if _energy < 100:
		_energy += energy
		emit_signal("energy_changed", _energy)


func _on_Skills_energy_received(new_energy: float):
	status.energy.current += new_energy
