extends Object
class_name SkillHandler


var _objects_states_handler: ObjectStatesHandler
var _caster: Player
var _skill_scene: Spatial
var _skill: Skill
var _skill_type: int
var _already_gain_energy: = false


func _init(
	objects_states_handler: ObjectStatesHandler,
	caster: Player,
	skill: Skill,
	scene: Resource,
	skill_type: int
) -> void:
	_objects_states_handler = objects_states_handler
	_caster = caster
	_skill = skill
	_skill_scene = scene.instance()
	_skill_type = skill_type


func execute(dto: ExecuteSkillDto) -> String:
	var skill_name = Uuid.v4()
	
	dto.caster = _caster
	dto.skill_name = skill_name
	dto.object_states = _objects_states_handler.generate(_skill_scene)
	
	_skill_scene.execute(dto)
	if _skill_scene is CollisionObject:
		_skill_scene.connect("body_entered", self, "_on_Skill_body_entered")
	_caster.skills.add_child(_skill_scene)
	_start_duration_timer()
	
	return skill_name


func _start_duration_timer() -> void:
	if _skill.duration > 0:
		_caster.get_tree().create_timer(_skill.duration)\
			.connect("timeout", _skill_scene, "_on_DurationTimer_timeout")
	else:
		_skill_scene._on_DurationTimer_timeout()


func _on_Skill_body_entered(target: Node) -> void:
	if target != null and target is Player:
		if (
			not _already_gain_energy and
			(
				_skill.damage(_skill_type, _caster, target) or
				_skill.heal(_caster, target) or
				_skill.buff(_caster, target, Vector3())
			)
		):
			_already_gain_energy = true
			_caster.change_energy(_skill.energy_gain)
