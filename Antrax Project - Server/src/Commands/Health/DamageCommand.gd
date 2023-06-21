extends ChangeHealthCommand
class_name DamageCommand


var skill_type: int
var items: = []
var ba_damage: int
var ba_pen: int
var skill_damage: int
var skill_pen: int


func _init(
	value: int,
	skill_type: int,
	caster: Player
).(value) -> void:
	self.skill_type = skill_type
	self.items = caster.inventory.items
	self.ba_damage = caster.stats.ba_damage
	self.ba_pen = caster.stats.ba_pen
	self.skill_damage = caster.stats.skill_damage
	self.skill_pen = caster.stats.skill_pen


func is_basic_attack() -> bool:
	return self.skill_type == SkillType.BASIC_ATTACK


func get_pen() -> int:
	return self.ba_pen if is_basic_attack() else self.skill_pen


func get_value() -> int:
	return value + (self.ba_damage if is_basic_attack() else self.skill_damage)


func get_armor(target: Player) -> int:
	return target.stats.armor if is_basic_attack() else target.stats.skill_armor


func execute(target: Player) -> void:
	if not .can_execute(): return
	
	var damage: int = target.calculate_damage(
		get_value(),
		get_pen(),
		get_armor(target)
	)
	
	target.take_damage(damage)
