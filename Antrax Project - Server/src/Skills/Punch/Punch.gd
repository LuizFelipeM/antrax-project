extends Area


const DURATION: = 0.13

var caster: Node


func execute(references: Dictionary) -> void:
	name = references.skill_name
	transform = references.transform


func cancel() -> void:
	remove()


func remove() -> void:
	rpc("remove")
	NodeHelper.safe_queue_free(self)
