extends Node
class_name NodeHelper


static func safe_queue_free(object: Object) -> void:
	if is_instance_valid(object):
		object.queue_free()
