extends RigidBody
class_name BombWorld


var dropped: = false
var holder: EntityBody


func _process(delta: float) -> void:
	if dropped:
		dropped = false
		apply_impulse(transform.basis.z, -transform.basis.z * 10)


func _on_ObjectiveArea_body_entered(body: Node) -> void:
	holder.skill_enablers.f = true


func _on_ObjectiveArea_body_exited(body: Node) -> void:
	holder.skill_enablers.f = false
