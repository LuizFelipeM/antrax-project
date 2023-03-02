extends Spatial


func execute(name: String, transform: Transform) -> void:
	self.name = name
	self.transform = transform


sync func remove() -> void:
	NodeHelper.safe_queue_free(self)
