extends KinematicBody
class_name PlayerControllers


export var skin_path: NodePath
#export var cast_point_path: NodePath

onready var skin: PlayerSkin = get_node(skin_path)
#onready var cast_point: = $Dummy/CastPoint

onready var status: = $Status
onready var camera: IsometricCamera = $IsometricCamera
onready var state_machine: StateMachine = $StateMachine


func _on_Skill_energy_received(new_energy: float):
	status.energy.current += new_energy


func _on_Status_health_depleated():
	queue_free()


func handle_health_change(value: float) -> void:
	status.health.current += value


func handle_energy_change(energy: float) -> void:
	status.energy.current += energy
