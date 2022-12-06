extends Node
class_name SkillManager


signal cast_canceled()

export var auto_attack: PackedScene
export var skill_1: PackedScene
export var skill_2: PackedScene
export var skill_3: PackedScene
export var skill_4: PackedScene
export var skill_5: PackedScene

var handler: SkillHandler = SkillHandler.new(self)
var enabled_to_cast_skill: = true
var _current_casting_action # String representing current action


func _ready() -> void:
	handler.register("auto_attack", auto_attack)
	handler.register("skill_1", skill_1)
	handler.register("skill_2", skill_2)
	handler.register("skill_3", skill_3)
	handler.register("skill_4", skill_4)
	handler.register("skill_5", skill_5)


func _unhandled_input(event: InputEvent) -> void:
	if enabled_to_cast_skill:
		if not _current_casting_action:
			_current_casting_action = handler.execute(event)
		
		if _current_casting_action and event.is_action_pressed("cancel"):
			handler.cancel(_current_casting_action)
			emit_signal("cast_canceled")


func on_cast_started() -> void:
	pass


func on_cast_ended() -> void:
	_current_casting_action = null


func on_cast_canceled() -> void:
	_current_casting_action = null


func interrupt() -> void:
	enabled_to_cast_skill = false
	if _current_casting_action:
		handler.interrupt(_current_casting_action)
		emit_signal("cast_canceled")


func resume() -> void:
	enabled_to_cast_skill = true
