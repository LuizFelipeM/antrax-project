extends Spatial


signal targeted(target)


func execute(dto: ExecuteSkillDto) -> void:
	name = dto.skill_name
	emit_signal("targeted", dto.caster)
	remove()


func _on_DurationTimer_timeout() -> void:
	remove()


func remove() -> void:
	rpc("remove")
	NodeHelper.safe_queue_free(self)
