extends Spatial


func _ready() -> void:
	set_as_toplevel(true)


func execute(command: ExecuteSkillCommand) -> void:
#	self.global_transform.basis.z  = -command.player.global_transform.basis.z
	self.global_transform = command.global_transform
	self.transform = command.transform
	pass


func update(origin: Vector3) -> void:
	transform.origin = origin


sync func remove() -> void:
	NodeHelper.safe_queue_free(self)
