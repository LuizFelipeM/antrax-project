extends Object
class_name Item


var id: String
var name: String
var health: int
var price: int
var move_speed: int
var armor: int
var ba_speed: int
var ba_damage: int
var ba_pen: int
var cd_reduction: int
var skill_armor: int
var skill_damage: int
var skill_pen: int
var buff: Buff


func _init(id: String, item_dictionary: Dictionary) -> void:
	self.id = id
	self.health = item_dictionary.Health
	self.price = item_dictionary.Price
	self.move_speed = item_dictionary.MoveSpeed
	self.armor = item_dictionary.Armor
	self.ba_speed = item_dictionary.BASpeed
	self.ba_damage = item_dictionary.BADamage
	self.ba_pen = item_dictionary.BAPen
	self.cd_reduction = item_dictionary.CDReduction
	self.skill_armor = item_dictionary.SkillArmor
	self.skill_damage = item_dictionary.SkillDamage
	self.skill_pen = item_dictionary.SkillPen
	self.buff = Buffs.get_buff(item_dictionary.Buff) if not str(item_dictionary.Buff).empty() else null
