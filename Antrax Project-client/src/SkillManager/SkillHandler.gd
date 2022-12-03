extends Node
class_name SkillHandler


var base_skill: = preload("res://generics/Skills/SkillWrapper/SkillWrapper.tscn")

var _manager: Node
var _skills: = {}


func _init(manager: Node) -> void:
	assert(manager != null, "No skill manager provided")
	_manager = manager


func register(action: String, skill: PackedScene, options: = {}) -> void:
	_skills[action] = base_skill.instance()
	_skills[action].caller = _manager.get_parent()
	_skills[action].skill = skill
	_skills[action].options = options
	_manager.add_child(_skills[action])


func unregister(action: String) -> void:
	if _skills.has(action):
		NodeHelper.safe_queue_free(_skills[action])
		_skills.erase(action)


func execute(event: InputEvent) -> Object:
	if event is InputEventMouseButton or event is InputEventKey:
		for action in _skills.keys():
			if event.is_action_pressed(action):
				_skills[action].execute()
				return action
	return null


func cancel(action: String) -> void:
	_skills[action].cancel()


func interrupt(action: String) -> void:
	_skills[action].cancel()
