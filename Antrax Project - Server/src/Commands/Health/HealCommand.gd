extends ChangeHealthCommand
class_name HealCommand


func _init(value: int).(value) -> void:
	pass


func execute(target: Player) -> void:
	if not .can_execute(): return
	target.change_health(value)
