extends Spatial


func execute(command: ExecuteSkillCommand) -> void:
	self.name = command.name
	self.transform = command.transform


sync func remove() -> void:
	NodeHelper.safe_queue_free(self)
