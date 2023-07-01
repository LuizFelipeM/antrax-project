extends KinematicBody
class_name Player


onready var skills: = $Skills
onready var buffs: = $Buffs
onready var movement: = $Movement
onready var hold_point: = $Skin/HoldPoint
onready var input_object_states: = ObjectStates.new(self)
onready var inventory: = $Inventory
onready var _stats: = $Stats

var id: int
var character: String
var team: int
var is_stuned: = false
var is_silenced: = false
## The output object states send for clients
var object_states: ObjectStates
## The total stats sum for interface
var stats: = {}


func _ready() -> void:
	_stats.connect("stat_value_changed", self, "_on_stat_value_changed")
	inventory.connect("items_changed", self, "_on_items_changed")
	buffs.connect("stat_buffs_changed", self, "_on_stat_buffs_changed")
	_set_layer()
	_claculate_stats()


func _set_layer() -> void:
	var team_props = Teams.PROPS.TEAM_1 if team == 1 else Teams.PROPS.TEAM_2
	set_collision_layer_bit(team_props.collision_layer, true)


func _claculate_stats() -> void:
	for stat_name in _stats.stat_builder.created_stat_names:
		_calculate_stat(stat_name)


func _calculate_stat(stat_name: String) -> void:
	stats[stat_name] = _stats.get(stat_name).value
	for item in inventory.items:
		if not stat_name in item: continue
		stats[stat_name] += item.get(stat_name)
	for buff in buffs.stat_buffs:
		if not stat_name == buff.stat: continue
		stats[stat_name] = buff.get_calculated_value(stats[stat_name])


func _on_stat_buffs_changed() -> void:
	_claculate_stats()


func _on_items_changed() -> void:
	_claculate_stats()


func _on_stat_value_changed(_value: int, stat_name: String) -> void:
	_calculate_stat(stat_name)


func take_damage(value: int) -> void:
	var damage: int = stats.shield - value
	if stats.shield > 0:
		stats.shield = clamp(damage, 0, 99999)
	if damage < 0:
		_stats.change_health(damage)


func heal(value: int) -> void:
	_stats.change_health(value)


func change_energy(value: int) -> void:
	_stats.change_energy(value)


func change_gold(value: int) -> void:
	_stats.change_gold(value)


func calculate_damage(damage: int, pen: int, armor: int) -> int:
	var effective_armor: = armor - pen
	var damage_multiplier: = MathHelper.diminishing_return(float(effective_armor))
	var effective_damage: = float(damage) * damage_multiplier
	return int(round(effective_damage))


func toggle_visibility() -> void:
	visible = not visible
	rpc("toggle_visibility", visible)


func remove() -> void:
	rpc("remove")
	NodeHelper.safe_queue_free(self)
