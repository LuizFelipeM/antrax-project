extends Object
class_name Skill


var id: String
var name: String
var team: int
var duration: float
var charges: int
var energy_gain: int
var energy_cost: int
var damage: int
var heal: int
var cast_time: float
var cast_slow: float
var cd: float
var cancel_cd: float
var type_cd: int
var energy_cost_cd: int
var energy_type_cd: int
var buff: Buff


func _init(id: String, skill_dictionary: Dictionary) -> void:
	self.id = id
	self.name = skill_dictionary.Name
	self.team = Teams[skill_dictionary.Team]
	self.duration = skill_dictionary.Duration
	self.charges = skill_dictionary.Charges
	self.energy_gain = skill_dictionary.EnergyGain
	self.energy_cost = skill_dictionary.EnergyCost
	self.damage = skill_dictionary.Damage
	self.heal = skill_dictionary.Heal
	self.cast_time = skill_dictionary.CastTime
	self.cast_slow = skill_dictionary.CastSlow
	self.cd = skill_dictionary.CD
	self.cancel_cd = skill_dictionary.CancelCD
	self.energy_cost_cd = skill_dictionary.EnergyCostCD
	self.buff = Buffs.get_buff(str(skill_dictionary.Buff)) if not str(skill_dictionary.Buff).empty() else null
	if not str(skill_dictionary.TypeCD).empty():
		self.type_cd = CdType[skill_dictionary.TypeCD]
	if not str(skill_dictionary.EnergyTypeCD).empty():
		self.energy_type_cd = CdType[skill_dictionary.EnergyTypeCD]


func can_use_energy_cost_cd(value: int) -> bool:
	return self.energy_cost_cd > 0 and self.energy_cost_cd <= value


func can_damage(caster: Player, target: Player) -> bool:
	return (
		self.damage > 0 and
		target != caster and
		self.team in Teams.AFFECT_ENEMY_LIST and
		Teams.are_enemies(caster, target)
	)


func can_heal(caster: Player, target: Player) -> bool:
	return (
		self.heal > 0 and
		self.team in Teams.AFFECT_ALLY_LIST and 
		Teams.are_allies(caster, target)
	)


func can_buff(caster: Player, target: Player) -> bool:
	if self.buff == null: return false
	return true


func has_stat_modifier() -> bool:
	return self.stat_modifier != null


func players_are_valids(caster: Player, target: Player) -> bool:
	return caster == null or target == null


func damage(skill_type: int, caster: Player, target: Player) -> bool:
	if players_are_valids(caster, target) or not can_damage(caster, target):
		return false
	var command: = DamageCommand.new(damage, skill_type, caster)
	command.execute(target)
	return true


func heal(caster: Player, target: Player) -> bool:
	if players_are_valids(caster, target) or not can_heal(caster, target):
		return false
	var command: = HealCommand.new(heal)
	command.execute(target)
	return true


func buff(caster: Player, target: Player, mouse_coordinates: Vector3) -> bool:
	if players_are_valids(caster, target) or not can_buff(caster, target):
		return false
	return buff.execute(caster, target, mouse_coordinates)
#
#	if can_gain_energy and not _already_gain_energy:
#		_caster.change_energy(_skill.energy_gain)
#		_already_gain_energy = true
