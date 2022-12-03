extends Spatial
class_name Skill


export var max_distance: = 10
export var distance: = 0
export var max_width: = 5
export var width: = 0

export var damage: = 0
export var energy: = 0
export var cooldown: = 0
export var time_to_live: = 1.0

var _caller: Node setget set_caller


func _on_body_entered(body: Node) -> void:
	print(body)
	if body.has_method("handle_hit"):
		body.handle_hit(damage)
		if _caller != null and _caller.has_method("handle_energy"):
			_caller.handle_energy(energy)


func _self_destruct(with_timer: = false):
	if with_timer:
		yield(get_tree().create_timer(time_to_live), "timeout")
	queue_free()


func set_caller(caller: Node):
	_caller = caller
