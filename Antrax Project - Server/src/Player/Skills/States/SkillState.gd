extends State
class_name SkillState


var player: Player


func _ready() -> void:
	yield(owner, "ready")
	player = owner
