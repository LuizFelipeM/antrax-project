extends RigidBody


func _ready() -> void:
	set_as_toplevel(true)


func execute(name: String, transform: Transform) -> void:
	self.transform = transform
	self.name = name


sync func update(transform: Transform) -> void:
	self.transform = transform


sync func remove() -> void:
	NodeHelper.safe_queue_free(self)
