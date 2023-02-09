extends Node


onready var skill_container: = owner

var timer: Timer
var indicator: MeshInstance


sync func cast_started(skill_type: String, cast_time: float) -> void:
	timer = NodeHelper.create_timer(cast_time, self)
	timer.connect("timeout", self, "_on_CastTimer_timeout")
	skill_container.player._status.change_cast(timer)
	
	if Skills.has_indicator(skill_type) and is_network_master():
		indicator = Skills.get_indicator(skill_type).instance()
		indicator.transform.origin.y = -skill_container.player._skin.scale.y/2
		skill_container.player._skills.add_child(indicator)


sync func cast_ended() -> void:
	skill_container.player._status.reset_cast()
	_on_CastTimer_timeout()


func _on_CastTimer_timeout() -> void:
	NodeHelper.safe_queue_free(timer)
	NodeHelper.safe_queue_free(indicator)
