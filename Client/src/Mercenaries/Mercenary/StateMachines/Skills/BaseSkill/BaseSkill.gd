extends MercenaryState
class_name BaseSkill


enum SkillType {SHOT, AOE}

# All cooldown and time variables are in seconds
export(SkillType) var type
export(PackedScene) var body

export var skill_cooldown: float = 0
export var energy_gain_per_charge: int = 0
export var energy_cost_per_charge: int = 0
export var max_range: int = 0
export var velocity: float = 0
export var charges: int = 1
export var charges_cooldown: float = 0
export var between_charges_cooldown: float = 0

onready var skill_handler: Node = _parent

var _caller: Node

# Cooldown timers
var _can_start_skill_cooldown_timer: = true
var _skill_cooldown_timer: SceneTreeTimer

var _can_start_between_charges_cooldown_timer: = true
var _between_charges_cooldown_timer: SceneTreeTimer

var _can_start_charges_cooldown_timer: = true
var _charges_cooldown_timer: SceneTreeTimer

onready var _can_start_self_destruct_timer: bool = type == SkillType.SHOT
var _self_destruct_timer: SceneTreeTimer


func _ready() -> void:
	_start_cooldown()
	ready()


func ready() -> void:
	pass


func _start_cooldown() -> void:
	_create_and_connect_timer(
		_skill_cooldown_timer,
		skill_cooldown,
		_can_start_skill_cooldown_timer,
		"_on_skill_cooldown_timer_timeout"
	)
#	if _cooldown_timer:
#		_can_start_cooldown_timer = false
#		_cooldown_timer = get_tree().create_timer(cooldown)
#		_cooldown_timer.connect("timeout", self, "_on_skill_cooldown_timer_timeout")


func enter(msg := {}) -> void:
	_create_and_connect_timer(
		_between_charges_cooldown_timer,
		between_charges_cooldown,
		_can_start_between_charges_cooldown_timer,
		"_on_between_charges_cooldown_timer_timeout"
	)
	_create_and_connect_timer(
		_charges_cooldown_timer,
		charges_cooldown,
		_can_start_charges_cooldown_timer,
		"_on_charges_cooldown_timer_timeout"
	)
	_create_and_connect_timer(
		_self_destruct_timer,
		max_range/velocity,
		_can_start_self_destruct_timer,
		"_on_self_destruct_timer_timeout"
	)
#	if _can_start_between_charges_cooldown_timer:
#		_can_start_between_charges_cooldown_timer = false
#		_between_charges_cooldown_timer = get_tree().create_timer(between_charges_cooldown)
#		_between_charges_cooldown_timer.connect("timeout", self, "_on_between_charges_cooldown_timer_timeout")


func _create_and_connect_timer(
		old_timer: SceneTreeTimer,
		time_sec: float,
		condition: bool,
		method: String
	) -> void:
	if condition:
		condition = false
		old_timer = get_tree().create_timer(time_sec)
		old_timer.connect("timeout", self, method)


func on_hit_gain_energy() -> void:
	if _caller != null and _caller.has_method("gain_energy") and energy_gain_per_charge > 0:
		_caller.gain_energy(energy_gain_per_charge)


func on_cast_spend_energy() -> void:
	if _caller != null and _caller.has_method("spend_energy") and energy_cost_per_charge > 0:
		_caller.spend_energy(energy_cost_per_charge)


func _on_skill_cooldown_timer_timeout() -> void:
	_can_start_skill_cooldown_timer = true
	on_cooldown_timeout()


func on_cooldown_timeout() -> void:
	pass


func _on_between_charges_cooldown_timer_timeout() -> void:
	_can_start_between_charges_cooldown_timer = true
	on_between_charges_cooldown_timeout()


func on_between_charges_cooldown_timeout() -> void:
	pass


func _on_charges_cooldown_timer_timeout() -> void:
	_can_start_charges_cooldown_timer = true
	on_charges_cooldown_timeout()


func on_charges_cooldown_timeout() -> void:
	pass


func _on_self_destruct_timer_timeout() -> void:
	on_self_destruct_timer_timeout()
	self.body.queue_free()


func on_self_destruct_timer_timeout() -> void:
	pass
