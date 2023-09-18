extends Area


signal targeted(target)


func execute(dto: ExecuteSkillDto) -> void:
	name = dto.skill_name
	transform = dto.transform


func _on_DurationTimer_timeout() -> void:
	remove()


func remove() -> void:
	rpc("remove")
	NodeHelper.safe_queue_free(self)


func _on_Punch_body_entered(target: Node) -> void:
	if target is Player:
		emit_signal("targeted", target)
