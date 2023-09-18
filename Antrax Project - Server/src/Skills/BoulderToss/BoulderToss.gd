extends Area

signal targeted(target)


# Make rock flight


func execute(dto: ExecuteSkillDto) -> void:
	set_as_toplevel(true)
	name = dto.skill_name
	transform = dto.transform
	global_transform.origin = dto.mouse_coordinates


func acquire_target() -> void:
	var bodies: = get_overlapping_bodies()
	for target in bodies:
		target(target)


func _on_Explosion_body_entered(body: Node) -> void:
	target(body)


func target(target: Node) -> void:
	if target is Player:
		emit_signal("targeted", target)


func _on_DurationTimer_timeout() -> void:
	remove()


func remove() -> void:
	rpc("remove")
	NodeHelper.safe_queue_free(self)
