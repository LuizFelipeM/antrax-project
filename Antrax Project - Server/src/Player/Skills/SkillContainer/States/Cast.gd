extends SkillState


var cast_timer: SceneTreeTimer


func enter(msg: = {}) -> void:
	var cast_time = _parent.get_attributes().CastTime
	rpc("cast_started", _parent.get_attributes().Name, cast_time)
	cast_timer = get_tree().create_timer(cast_time)
	cast_timer.connect("timeout", self, "_on_CastTimer_timeout", [msg])


func exit() -> void:
	rpc("cast_ended")
	if cast_timer != null:
		cast_timer.disconnect("timeout", self, "_on_CastTimer_timeout")
		cast_timer = null


func _on_CastTimer_timeout(msg: = {}) -> void:
	state_machine.transition_to(str(_parent.name, "/Execute"), msg)
