extends Spatial


const DURATION: = 5.0


func execute(dto: ExecuteSkillDto) -> void:
	set_as_toplevel(true)
	name = dto.skill_name
	transform.origin = dto.mouse_coordinates


func _on_DurationTimer_timeout() -> void:
	remove()


func remove() -> void:
	rpc("remove")
	NodeHelper.safe_queue_free(self)
