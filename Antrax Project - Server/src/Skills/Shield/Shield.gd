extends Spatial


signal targeted(target)


func execute(dto: ExecuteSkillDto) -> void:
	set_as_toplevel(true)
	name = dto.skill_name
	transform = dto.transform
	global_transform.origin = dto.mouse_coordinates
	acquire_target(dto.caster)
	remove()

func acquire_target(caster: Player) -> void:
	var target: = caster
	var team: = Teams.get_team(caster)
	var players: = get_tree().get_nodes_in_group(team.name)
	
	var distance_to_nearest_target: float = INF
	var from: = global_transform.origin
	
	for player in players:
		var distance: = from.distance_to(player.global_transform.origin)
		if distance_to_nearest_target == INF or distance < distance_to_nearest_target:
			distance_to_nearest_target = distance
			target = player
	
	emit_signal("targeted", target)


func _on_DurationTimer_timeout() -> void:
	remove()


func remove() -> void:
	rpc("remove")
	NodeHelper.safe_queue_free(self)
