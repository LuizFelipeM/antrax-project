extends PlayerState
class_name SkillState


export (Array, Resource) var test


func physics_process(delta: float) -> void:
	pass

func unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("skill_r"):
		print("ultimate")
