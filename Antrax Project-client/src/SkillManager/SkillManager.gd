extends Node
class_name SkillManager


#signal casting_skill(event)

export var lmb_skill: PackedScene
export var rmb_skill: PackedScene
export var q_skill: PackedScene

var handler: SkillHandler = SkillHandler.new()
var _is_casting: = false


func _ready() -> void:
	handler.register(self, "lmb", lmb_skill)
	handler.register(self, "rmb", rmb_skill)
	handler.register(self, "q", q_skill)


func _input(event: InputEvent) -> void:
	if not _is_casting:
		handler.execute(event)


func on_cast_started() -> void:
	_is_casting = true


func on_cast_ended() -> void:
	_is_casting = false
