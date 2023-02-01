extends Node
class_name Cast


onready var player: = owner


sync func cast_started(cast_time: float) -> void:
	var timer: = NodeHelper.create_timer(cast_time, self)
	timer.connect("timeout", self, "_on_CastTimer_timeout", [timer])
	player._status.change_cast(timer)


func _on_CastTimer_timeout(timer: Timer) -> void:
	NodeHelper.safe_queue_free(timer)
