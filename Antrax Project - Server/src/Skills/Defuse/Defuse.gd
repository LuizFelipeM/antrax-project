extends RigidBody


const DURATION: = 0


func execute(references: Dictionary) -> void:
	name = references.skill_name
#	caster = references.caster
#	Implement the win cenario


func _on_DurationTimer_timeout() -> void:
	# Implement the remove deployed bomb
	remove()


func remove() -> void:
	rpc("remove")
	NodeHelper.safe_queue_free(self)
