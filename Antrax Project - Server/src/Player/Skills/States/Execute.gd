extends SkillState


var _skill_scene: PackedScene
var _skill_instance: Node
var _skill_name_att: String

var _skill_name: String
var _transition_msg: = {}


func enter(msg: = {}) -> void:
	if _skill_scene == null:
		_skill_scene = _parent.get_scene()
	
	if _skill_name_att.empty():
		_skill_name_att = _parent.get_attributes().Name
	
	if _skill_instance == null:
		_skill_instance = _skill_scene.instance()
	
	_skill_name = str(_skill_name_att, "_", player.name, "_", _skill_instance.get_instance_id())
	
	_transition_msg = {
		name = _skill_name_att,
		skill_name = _skill_name,
		transform = msg.transform,
		global_transform = msg.global_transform
	}


func execute() -> void:
	_skill_instance.execute(
		_skill_name,
		_transition_msg,
		player
	)
	
	player.skills.add_child(_skill_instance)
	state_machine.transition_to("Idle")


func on_transitioned_msg() -> Dictionary:
	return _transition_msg
