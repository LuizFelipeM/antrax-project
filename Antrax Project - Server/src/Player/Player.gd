extends KinematicBody
class_name Player


onready var stats: = $Stats
onready var skills: = $Skills
onready var buffs: = $Buffs
onready var movement: = $Movement
onready var hold_point: = $Skin/HoldPoint
onready var input_object_states: = ObjectStates.new(self)

var id: int
var character: String
# The output object states send for clients
var object_states: ObjectStates


func _ready() -> void:
	_set_layer()


func _set_layer() -> void:
	var team = Teams.PROPS.TEAM_1 if is_in_group(Teams.PROPS.TEAM_1.name) else Teams.PROPS.TEAM_2
	set_collision_layer_bit(team.collision_layer, true)


func change_health(command: ChangeHealthCommand) -> void:
	stats.change_health(command)


#func take_damage(value: int, skill_type: int) -> void:
#	if value > 0:
#		var health_calc: int = buffs.on_damage_received(value)
#		stats.change_health(-health_calc, skill_type)


func heal(value: int) -> void:
	if value > 0:
		var health_calc: int = buffs.on_damage_received(value)
		stats.change_health(health_calc)


func change_energy(energy_value: int) -> void:
	stats.change_energy(energy_value)


func add_buff(buff: Node) -> void:
	buffs.add_child(buff)


func remove() -> void:
	rpc("remove")
	NodeHelper.safe_queue_free(self)
