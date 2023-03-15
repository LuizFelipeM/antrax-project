extends Area


const DURATION: = 0.13


func execute(command: ExecuteSkillCommand) -> void:
	name = command.skill_name
	transform = command.transform


func _on_DurationTimer_timeout() -> void:
	remove()


func remove() -> void:
	rpc("remove")
	NodeHelper.safe_queue_free(self)
