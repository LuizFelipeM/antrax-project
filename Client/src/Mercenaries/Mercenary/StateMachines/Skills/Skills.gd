extends MercenaryState


signal energy_gained(energy)
signal energy_spent(energy)


func gain_energy(energy: float) -> void:
	emit_signal("energy_gained", energy)


func spend_energy(energy: float) -> void:
	emit_signal("energy_spent", energy)


func unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("skill_lmb"):
		_state_machine.transition_to("Skills/LMB")
