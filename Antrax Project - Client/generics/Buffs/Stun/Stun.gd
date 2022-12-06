extends BaseBuff


var affected_body: EntityBody


func _process(delta: float) -> void:
	affected_body.interrupt()


func execute(body: Node) -> void:
	if body is EntityBody:
		affected_body = body
		NodeHelper.create_timer(duration, body)\
			.connect("timeout", self, '_on_DurationTimer_timeout')
	else:
		NodeHelper.safe_queue_free(self)


func _on_DurationTimer_timeout() -> void:
	set_process(false)
	affected_body.resume()
	NodeHelper.safe_queue_free(self)
