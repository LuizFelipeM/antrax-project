extends Object
class_name SkillHandler


const AFFECT_ENEMY_LIST: = [Teams.ENEMY, Teams.BOTH]
const AFFECT_ALLY_LIST: = [Teams.ALLY, Teams.BOTH]

var _objects_states_handler: ObjectStatesHandler
var _caster: Player
var _skill: Spatial
var _attributes: Dictionary


func _init(objects_states_handler: ObjectStatesHandler, caster: Player, scene: Resource, attributes: Dictionary) -> void:
	_objects_states_handler = objects_states_handler
	_caster = caster
	_skill = scene.instance()
	_attributes = attributes


func execute(references: Dictionary) -> String:
	var skill_name = Uuid.v4()
	
	references.caster = _caster
	references.skill_name = skill_name
	references.object_states = _objects_states_handler.generate(_skill)
	_skill.execute(references)
	if _skill is CollisionObject:
		_skill.connect("body_entered", self, "_on_Skill_body_entered")
	_caster.skills.add_child(_skill)
	_start_duration_timer()
	
	return skill_name


func _start_duration_timer() -> void:
	if _skill.DURATION > 0:
		_caster.get_tree().create_timer(_skill.DURATION)\
			.connect("timeout", _skill, "_on_DurationTimer_timeout")
	else:
		_skill._on_DurationTimer_timeout()


func _on_Skill_body_entered(target: Node) -> void:
	var gain_energy: = false
	
	if target != null and target is Player:
		if _can_apply_damage(target):
			gain_energy = true
			target.deal_damage(_attributes.Damage)
		
		if _can_apply_heal(target):
			gain_energy = true
			target.heal(_attributes.Heal)
		
		if _can_apply_buff(target):
			BuffHandler.new(target, _attributes.Buff)
	
	if gain_energy:
		_caster.change_energy(_attributes.EnergyGain)


func _can_apply_damage(target: Node) -> bool:
	return (
		Teams[_attributes.Team] in AFFECT_ENEMY_LIST and
		target != _caster and
		Teams.get_team(_caster).name != Teams.get_team(target).name
	)


func _can_apply_heal(target: Node) -> bool:
	return (
		Teams[_attributes.Team] in AFFECT_ALLY_LIST and
		Teams.get_team(_caster).name == Teams.get_team(target).name
	)


func _can_apply_buff(target: Node) -> bool:
	if str(_attributes.Buff).empty():
		return false
	
	match Teams[_attributes.BuffType]:
		Teams.BOTH:
			return true
		Teams.ALLY:
			return Teams.get_team(_caster).name == Teams.get_team(target).name
		Teams.ENEMY:
			return Teams.get_team(_caster).name != Teams.get_team(target).name
	
	return false
