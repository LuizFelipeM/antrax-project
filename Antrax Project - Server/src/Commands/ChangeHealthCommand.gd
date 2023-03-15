extends Object
class_name ChangeHealthCommand


enum TYPE { DAMAGE, HEAL }

var type: int
var skill_type: int
var value: int
var ba_pen: int
var skill_pen: int


func _init(type: int, skill_type: int, value: int, ba_pen: = 0, skill_pen: = 0) -> void:
	self.type = type
	self.skill_type = skill_type
	self.value = value
	self.ba_pen = ba_pen
	self.skill_pen = skill_pen


func can_execute() -> bool:
	return value > 0
