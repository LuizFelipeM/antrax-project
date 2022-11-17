extends Node
class_name SkillManager


var base_skill: = preload("res://generics/Skills/SkillWrapper/SkillWrapper.tscn")

export var lmb_skill: PackedScene
export var rmb_skill: PackedScene

var lmb_base_skill: SkillWrapper
var rmb_base_skill: SkillWrapper


func _ready() -> void:
	lmb_base_skill = base_skill.instance()
	lmb_base_skill.caller = get_parent()
	lmb_base_skill.skill = lmb_skill
	add_child(lmb_base_skill)
	
	rmb_base_skill = base_skill.instance()
	rmb_base_skill.caller = get_parent()
	rmb_base_skill.skill = rmb_skill
	add_child(rmb_base_skill)


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("lmb"):
		lmb_base_skill.execute()
	
	if event.is_action_pressed("rmb"):
		rmb_base_skill.execute()
