extends Area


const DURATION: = 0.13


func execute(dto: ExecuteSkillDto) -> void:
	name = dto.skill_name
	transform = dto.transform


func _on_DurationTimer_timeout() -> void:
	remove()


func remove() -> void:
	rpc("remove")
	NodeHelper.safe_queue_free(self)
