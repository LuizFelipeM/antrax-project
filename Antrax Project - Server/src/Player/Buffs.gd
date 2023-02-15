extends Node


# Returns 0 if no damage need to be deal to life
func on_damage_received(value: float) -> float:
	var unmanaged_damage: = 0.0
	
	var buff_can_change_damage: = false
	for b in get_children():
		if b.has_method("execute_on_damage"):
			buff_can_change_damage = true
			unmanaged_damage += b.execute_on_damage(value)
	return unmanaged_damage if buff_can_change_damage else value


# Returns 0 if no damage need to be deal to life
func on_heal_received(value: float) -> float:
	var unmanaged_heal: = 0.0
	
	var buff_can_change_heal: = false
	for b in get_children():
		if b.has_method("execute_on_heal"):
			buff_can_change_heal = true
			unmanaged_heal += b.execute_on_heal(value)
	return unmanaged_heal if buff_can_change_heal else value
