extends Area


signal targeted(target)


# Make character jump when smashing
#func _physics_process(delta: float) -> void:
#	var velocity: = _direction * _range
#	_caster.move_and_slide(velocity, Vector3.UP)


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
