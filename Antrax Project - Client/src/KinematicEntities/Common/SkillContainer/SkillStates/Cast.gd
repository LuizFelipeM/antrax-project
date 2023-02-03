extends Node


onready var skill_container: = owner


sync func cast_started(cast_time: float) -> void:
	var timer: = NodeHelper.create_timer(cast_time, self)
	timer.connect("timeout", self, "_on_CastTimer_timeout", [timer])
	skill_container.player._status.change_cast(timer)


func _on_CastTimer_timeout(timer: Timer) -> void:
	NodeHelper.safe_queue_free(timer)
