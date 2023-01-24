extends Node
class_name NodeHelper


static func safe_queue_free(object: Object) -> void:
	if is_instance_valid(object):
		object.queue_free()


static func create_timer(time: float, body: Node) -> Timer:
	var timer: Timer = Timer.new() # XISTO Fix timer create
	timer.one_shot = true
	timer.autostart = true
	body.add_child(timer)
	return timer
