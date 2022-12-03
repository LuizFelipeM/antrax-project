extends KinematicBody
class_name Mercenary


export var status_path: NodePath
export var camera_path: NodePath
export var state_machines_path: NodePath
export var skin_mesh_path: NodePath
export var cast_point_path: NodePath

onready var status: = get_node(status_path)
onready var camera: IsometricCamera = get_node(camera_path)
onready var state_machines: StateMachine = get_node(state_machines_path)
onready var skin_mesh: SkinMesh = get_node(skin_mesh_path)
onready var cast_point: Position3D = get_node(cast_point_path)


func handle_hit(damage: float) -> void:
	_on_health_changed(-damage)


func handle_heal(health: float) -> void:
	_on_health_changed(health)


func _on_health_changed(value: float) -> void:
	status.health.current += value


func _on_energy_changed(energy: float) -> void:
	status.energy.current += energy


func _on_Status_health_depleated() -> void:
	queue_free()


func _on_Skills_energy_gained(energy: float) -> void:
	_on_energy_changed(energy)


func _on_Skills_energy_spent(energy: float) -> void:
	_on_energy_changed(-energy)


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("test_one"):
		print("test_one")
		skin_mesh.moves_transition(SkinMesh.MovesStates.WALK_SHOOT)
	if event.is_action_pressed("test_two"):
		print("test_two")
		skin_mesh.animation_tree["parameters/WalkLMB/LMB/active"] = true
