extends SkillState


var _skill_scene: PackedScene
var _skill_instance: Node
var _skill_name_att: String

var _references: = {}


func enter(msg: = {}) -> void:
	if _skill_scene == null:
		_skill_scene = _parent.get_scene()
	
	if _skill_name_att.empty():
		_skill_name_att = _parent.get_attributes().Name
	
	_skill_instance = _skill_scene.instance()
	_references = {
		name = _skill_name_att,
		skill_name = str(_skill_name_att, "_", player.name, "_", _skill_instance.get_instance_id())
	}
	rpc_id(int(player.name), "get_transforms")


remote func transforms_callback(transform: Transform, global_transform: Transform) -> void:
	_references.transform = transform
	_references.global_transform = global_transform
	_skill_instance.execute(_references, player)	
	rpc("cast_skill", _references.name, _references.skill_name, transform)
	player.skills.add_child(_skill_instance)
	state_machine.transition_to("Idle")
