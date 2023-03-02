extends Spatial
class_name CommonBasePlayerSkills


onready var objects_states: = ObjectsStatesHandler.new()


func _physics_process(delta: float) -> void:
	objects_states.process(self, { M = "_on_Movement_update" })


func _on_Movement_update(_state_key: String, object_key: String, value: Vector3) -> void:
	var node: = get_node_or_null(object_key)
	if node != null:
		node.update(value)


sync func update(states: Dictionary) -> void:
	objects_states.add(states)

