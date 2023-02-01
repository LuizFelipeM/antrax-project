extends SkillState


var cast_timer: Timer


func enter(msg: = {}) -> void:
	var cast_time = _parent.get_attributes().CastTime
	cast_timer = NodeHelper.create_timer(cast_time, self)
	cast_timer.connect("timeout", self, "_on_CastTimer_timeout", [msg])
	rpc("cast_started", cast_time)


func exit() -> void:
	if cast_timer != null:
		NodeHelper.safe_queue_free(cast_timer)
		cast_timer = null


func _on_CastTimer_timeout(msg: = {}) -> void:
	state_machine.transition_to(str(_parent.name, "/Execute"), msg)
