extends Object
class_name ChangeHealthCommand


var value: int


func _init(value: int) -> void:
	self.value = value


func execute(target: Player) -> void:
	pass


func can_execute() -> bool:
	return self.value > 0
