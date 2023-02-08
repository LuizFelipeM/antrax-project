extends State
class_name SkillState


var player: Player


func _ready() -> void:
	yield(state_machine, "ready")
	player = state_machine.player
