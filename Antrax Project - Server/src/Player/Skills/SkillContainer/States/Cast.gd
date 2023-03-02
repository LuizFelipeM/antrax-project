extends SkillState


var cast_timer: SceneTreeTimer


func enter(msg: = {}) -> void:
	var energy_cost: int = _parent.skill_attributes.EnergyCost
	
	if energy_cost <= player.player_status.energy:
		start_cast(msg)
		if energy_cost > 0:
			player.change_energy(-energy_cost)
	else:
		state_machine.transition_to("Idle")


func start_cast(msg: Dictionary) -> void:
	var slow: float = _parent.skill_attributes.CastSlow
	state_machine.player.movement.slow = slow
	var cast_time: float = _parent.skill_attributes.CastTime
	rpc("cast_started", _parent.skill_attributes.Name, cast_time)
	cast_timer = get_tree().create_timer(cast_time)
	cast_timer.connect("timeout", self, "_on_CastTimer_timeout", [msg])


func exit() -> void:
	state_machine.player.movement.slow = 0
	rpc("cast_ended")
	if cast_timer != null:
		cast_timer.disconnect("timeout", self, "_on_CastTimer_timeout")
		cast_timer = null


func _on_CastTimer_timeout(msg: Dictionary) -> void:
	state_machine.transition_to(str(_parent.name, "/Execute"), msg)
