extends KinematicBody
class_name Player


onready var player_status: = $PlayerStatus
onready var skills: = $Skills

var id: int
var character: String


func _ready() -> void:
	_set_layer()


func _set_layer() -> void:
	var team = Teams.PROPS.TEAM_1 if is_in_group(Teams.PROPS.TEAM_1.name) else Teams.PROPS.TEAM_2
	set_collision_layer_bit(team.collision_layer, true)


func change_health(health_value: float) -> void:
	player_status.change_health(health_value)
	Console.println(str("[Player] change_health - health_value ", health_value))


func change_energy(energy_value: float) -> void:
	player_status.change_energy(energy_value)
	Console.println(str("[Player] change_energy - energy_value ", energy_value))
