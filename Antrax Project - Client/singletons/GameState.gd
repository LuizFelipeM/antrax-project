extends Node


signal round_started(durantion)
signal preparation_round_started(duration)
signal match_ended()

remote var rounds_won: = {
	1: 0,
	2: 0
}


remote func start_round(duration: float) -> void:
	emit_signal("round_started", duration)


remote func start_preparation_round(duration: float) -> void:
	emit_signal("preparation_round_started", duration)


remote func end_match() -> void:
	emit_signal("match_ended")
