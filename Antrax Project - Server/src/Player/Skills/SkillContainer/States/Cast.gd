extends SkillState


var cast_timer: SceneTreeTimer
var cast_debuff: StatModification


func enter(msg: = {}) -> void:
	var energy_cost: int = _parent.skill.energy_cost
	
	if energy_cost <= player.stats.energy:
		if energy_cost > 0:
			player.change_energy(-energy_cost)
		start_cast(msg)
	else:
		state_machine.transition_to("Idle")


func start_cast(msg: Dictionary) -> void:
	var cast_time: float = _parent.skill.cast_time
	if _parent.is_basic_attack():
		cast_time *= (1 - MathHelper.increasing_return(player.stats.ba_speed))
	
	cast_debuff = StatModification.new(
		StatsHelper.NAMES.move_speed,
		_get_slow_value(),
		StatModificationValueType.PERCENTAGE,
		cast_time,
		player
	)
	rpc("cast_started", _parent.skill.id, cast_time)
	cast_timer = get_tree().create_timer(cast_time)
	cast_timer.connect("timeout", self, "_on_CastTimer_timeout", [msg])


func exit() -> void:
	if cast_debuff != null:
		cast_debuff.remove()
	rpc("cast_ended")
	if cast_timer != null:
		cast_timer.disconnect("timeout", self, "_on_CastTimer_timeout")
		cast_timer = null


func _get_slow_value() -> float:
	var slow: float = _parent.skill.cast_slow
	return (1.0 - slow)


func _on_CastTimer_timeout(msg: Dictionary) -> void:
	state_machine.transition_to(str(_parent.name, "/Execute"), msg)
