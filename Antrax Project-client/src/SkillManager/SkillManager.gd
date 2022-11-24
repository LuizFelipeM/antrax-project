extends Node
class_name SkillManager


#signal casting_skill(event)

export var auto_attack: PackedScene
export var skill_1: PackedScene
export var skill_2: PackedScene

var handler: SkillHandler = SkillHandler.new(self)
var _is_casting: = false


func _ready() -> void:
	handler.register("auto_attack", auto_attack)
	handler.register("skill_1", skill_1)
	handler.register("skill_2", skill_2)


func _input(event: InputEvent) -> void:
	if not _is_casting:
		handler.execute(event)


func on_cast_started() -> void:
	_is_casting = true


func on_cast_ended() -> void:
	_is_casting = false
