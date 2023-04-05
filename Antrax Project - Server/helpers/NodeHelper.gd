extends Object
class_name NodeHelper


static func safe_queue_free(object: Object) -> void:
	if object != null and is_instance_valid(object):
		object.queue_free()


static func create_timer(time: float, body: Node) -> Timer:
	var timer: Timer = Timer.new() # XISTO Fix timer create
	timer.one_shot = true
	timer.autostart = true
	timer.wait_time = time
	body.add_child(timer)
	return timer


static func safe_connect(node: Object, signal_name: String, target: Object, method: String, binds: = []) -> void:
	if not node.is_connected(signal_name, target, method):
		node.connect(signal_name, target, method, binds)


static func safe_disconnect(node: Object, signal_name: String, target: Object, method: String) -> void:
	if node.is_connected(signal_name, target, method):
		node.disconnect(signal_name, target, method)
