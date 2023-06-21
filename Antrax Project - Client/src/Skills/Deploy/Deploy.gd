extends Spatial


func _ready() -> void:
	set_as_toplevel(true)


func execute(command: ExecuteSkillCommand) -> void:
	self.global_transform = command.global_transform
	self.transform = command.transform


sync func remove() -> void:
	NodeHelper.safe_queue_free(self)


func _on_DefuseArea_body_entered(body: Node) -> void:
	# Show text notification for defuse:
	# Pressione F para desarmar a bomba
	pass
