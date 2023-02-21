extends Spatial


func _ready() -> void:
	set_as_toplevel(true)


func execute(name: String, transform: Transform) -> void:
	self.transform = transform
	self.name = name


#sync func update(transform: Transform) -> void:
#	self.transform = transform

func update(origin: Vector3) -> void:
	transform.origin = origin


sync func remove() -> void:
	NodeHelper.safe_queue_free(self)
