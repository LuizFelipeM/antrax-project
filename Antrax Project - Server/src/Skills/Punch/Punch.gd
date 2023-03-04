extends Area


const DURATION: = 0.13


func execute(references: Dictionary) -> void:
	name = references.skill_name
	transform = references.transform


func _on_DurationTimer_timeout() -> void:
	remove()


func remove() -> void:
	rpc("remove")
	NodeHelper.safe_queue_free(self)
