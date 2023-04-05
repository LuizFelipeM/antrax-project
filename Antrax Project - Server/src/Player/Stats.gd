extends Node


signal stat_value_changed(value, stat_name)

onready var player: Player = owner
onready var player_status: = Characters.get_character(player.character)

onready var stat_builder: = StatBuilder.new(self, "_on_Stat_value_changed")

# Fix
onready var shield: = stat_builder.create(StatsHelper.enum_to_string(StatsHelper.NAMES.shield), 0, 0)
onready var health: = stat_builder.create(StatsHelper.enum_to_string(StatsHelper.NAMES.health), 0, player_status.health, player_status.health)
onready var energy: = stat_builder.create("energy", 0, 0, 100)
onready var gold: = stat_builder.create("gold", 0, 1000) # Used only for debugging
onready var move_speed: = stat_builder.create("move_speed", 0, player_status.move_speed)
onready var armor: = stat_builder.create("armor", 0, player_status.armor)
onready var ba_speed: = stat_builder.create("ba_speed", 0, player_status.ba_speed)
onready var ba_damage: = stat_builder.create("ba_damage", 0, player_status.ba_damage)
onready var ba_pen: = stat_builder.create("ba_pen", 0, player_status.ba_pen)
onready var cd_reduction: = stat_builder.create("cd_reduction", 0, 0)
onready var skill_armor: = stat_builder.create("skill_armor", 0, player_status.skill_armor)
onready var skill_damage: = stat_builder.create("skill_damage", 0, player_status.skill_damage)
onready var skill_pen: = stat_builder.create("skill_pen", 0, player_status.skill_pen)


remote func load_stats() -> void:
	var stats: = {}
	for stat_name in stat_builder.created_stat_names:
		stats[stat_name] = get(stat_name).to_dictionary()
	rpc("stats_callback", stats)


func change_shield(value: int) -> void:
	shield.value += value


func change_health(value: int) -> void:
	health.value += value


func change_energy(value: int) -> void:
	energy.value += value


func change_gold(value: int) -> void:
	gold.value += value


func _on_Stat_value_changed(value: int, stat_name: String) -> void:
	emit_signal("stat_value_changed", value, stat_name)
	rpc("set_stat", value, stat_name)
