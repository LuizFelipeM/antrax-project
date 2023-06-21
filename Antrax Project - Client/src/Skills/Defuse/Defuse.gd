extends Spatial


func execute(command: ExecuteSkillCommand) -> void:
	self.transform = command.transform
	pass


sync func remove() -> void:
	NodeHelper.safe_queue_free(self)
