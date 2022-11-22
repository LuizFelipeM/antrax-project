extends RigidBody
class_name BombWorld


export var deploy_skill: PackedScene

var dropped: = false
var holder: PlayerControllers


func _process(delta: float) -> void:
	if dropped:
		dropped = false
		apply_impulse(transform.basis.z, -transform.basis.z * 10)


func _on_ObjectiveArea_body_entered(body: Node) -> void:
	holder.skill_manager.handler.register(holder.skill_manager, "f", deploy_skill)


func _on_ObjectiveArea_body_exited(body: Node) -> void:
	holder.skill_manager.handler.unregister("f")
