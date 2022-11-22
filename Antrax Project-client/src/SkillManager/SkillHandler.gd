extends Node
class_name SkillHandler


var base_skill: = preload("res://generics/Skills/SkillWrapper/SkillWrapper.tscn")

var _skills: = {}


func register(manager: Node, action: String, skill: PackedScene) -> void:
	_skills[action] = base_skill.instance()
	_skills[action].caller = manager.get_parent()
	_skills[action].skill = skill
	manager.add_child(_skills[action])


func unregister(action: String) -> void:
	NodeHelper.safe_queue_free(_skills[action])
	_skills.erase(action)


func execute(event: InputEvent) -> void:
	if event is InputEventMouseButton or event is InputEventKey:
		for action in _skills.keys():
			if event.is_action_pressed(action):
				_skills[action].execute()
