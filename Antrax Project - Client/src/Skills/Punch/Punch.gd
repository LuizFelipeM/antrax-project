extends Spatial


func execute(name: String, transform: Transform) -> void:
	self.transform = transform
	self.name = name


sync func remove() -> void:
	NodeHelper.safe_queue_free(self)
