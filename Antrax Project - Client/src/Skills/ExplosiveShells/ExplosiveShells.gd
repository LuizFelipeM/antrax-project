extends Spatial


onready var explosion: = $Explosion


func _ready() -> void:
	set_as_toplevel(true)


func execute(command: ExecuteSkillCommand) -> void:
	self.global_transform = command.global_transform
	self.transform = command.transform


func update(origin: Vector3) -> void:
	transform.origin = origin


sync func explode() -> void:
	explosion.visible = true


sync func remove() -> void:
	NodeHelper.safe_queue_free(self)
