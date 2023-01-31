extends SkillState


var cast_timer: Timer


func enter(msg := {}) -> void:
	var a = _parent.get_attributes().CastTime
	cast_timer = NodeHelper.create_timer(a, self)
	cast_timer.connect("timeout", self, "_on_CastTimer_timeout", [msg])


func exit() -> void:
	if cast_timer != null:
		NodeHelper.safe_queue_free(cast_timer)
		cast_timer = null


func on_transitioned_msg() -> Dictionary:
	return { cast_time = _parent.get_attributes().CastTime }


func _on_CastTimer_timeout(msg: = {}) -> void:
	state_machine.transition_to(str(_parent.name, "/Execute"), msg)
