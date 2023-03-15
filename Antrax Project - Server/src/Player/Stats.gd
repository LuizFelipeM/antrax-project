extends Node


onready var player: Player = owner
onready var player_status: = Characters.get_attributes(player.character)

onready var health: = Stat.new(0, player_status.Health, player_status.Health)
onready var energy: = Stat.new(0, 0, 100)
onready var move_speed: = Stat.new(0, player_status.MoveSpeed)
onready var armor: = Stat.new(0, player_status.Armor)
onready var ba_speed: = Stat.new(0, player_status.BASpeed)
onready var ba_damage: = Stat.new(0, player_status.BADamage)
onready var ba_pen: = Stat.new(0, player_status.BAPen)
onready var skill_armor: = Stat.new(0, player_status.SkillArmor)
onready var skill_damage: = Stat.new(0, player_status.SkillDamage)
onready var skill_pen: = Stat.new(0, player_status.SkillPen)


func _ready() -> void:
	health.connect("value_changed", self, "_on_Stat_value_changed", ["health"])
	energy.connect("value_changed", self, "_on_Stat_value_changed", ["energy"])
	move_speed.connect("value_changed", self, "_on_Stat_value_changed", ["move_speed"])
	armor.connect("value_changed", self, "_on_Stat_value_changed", ["armor"])
	ba_damage.connect("value_changed", self, "_on_Stat_value_changed", ["ba_damage"])
	ba_pen.connect("value_changed", self, "_on_Stat_value_changed", ["ba_pen"])
	skill_armor.connect("value_changed", self, "_on_Stat_value_changed", ["skill_armor"])
	skill_damage.connect("value_changed", self, "_on_Stat_value_changed", ["skill_damage"])
	skill_pen.connect("value_changed", self, "_on_Stat_value_changed", ["skill_pen"])


remote func load_stats() -> void:
	rpc("stats_callback", {
		health = health.to_dictionary(),
		energy = energy.to_dictionary(),
		move_speed = move_speed.to_dictionary(),
		armor = armor.to_dictionary(),
		ba_damage = ba_damage.to_dictionary(),
		ba_pen = ba_pen.to_dictionary(),
		skill_armor = skill_armor.to_dictionary(),
		skill_damage = skill_damage.to_dictionary(),
		skill_pen = skill_pen.to_dictionary(),
	})


#func change_health(value: int, skill_type: int) -> void:
func change_health(command: ChangeHealthCommand) -> void:
	if not command.can_execute(): return
	
	var value_updated: = command.value
	if command.type == ChangeHealthCommand.TYPE.DAMAGE:
		value_updated = _calculate_damage(command)
	
	health.value += value_updated


func change_energy(value: int) -> void:
	energy.value += value


# Curves that can be used for armor/skill armor calculation:
#	f(x) = 2 - (150/(150 - x)) (only if x >= 0 and x <= 150)
#	f(x) = 35/(35 + x)
func _calculate_damage(command: ChangeHealthCommand) -> int:
	var used_armor: = 0.0
	var used_pen: = 0.0
	
	if command.skill_type == Skills.TYPE.BASIC_ATTACK:
		used_armor = armor.value
		used_pen = command.ba_pen
	else:
		used_armor = skill_armor.value
		used_pen = command.skill_pen
	
	var effective_armor: = used_armor - used_pen
	var damage_multiplier: = 35.0 / (35.0 + float(effective_armor))
	var effective_damage: = float(command.value) * damage_multiplier
	return -int(round(effective_damage))


func _on_Stat_value_changed(value: int, stat_name: String) -> void:
	rpc("set_stat", value, stat_name)
