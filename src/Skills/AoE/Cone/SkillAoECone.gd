extends Area


export var damage: = 15
export var energy_generated: = 5

var velocity: = Vector3.ZERO


func _on_SkillAoECone_body_entered(body: Node):
	if body.has_method("handle_hit"):
		body.handle_hit(damage)


func _self_destruct():
	queue_free()
