extends Node
class_name SkillWrapper
# A wrapper to be initialized, this class control the inner instantiation
# of the skill instance subclass for charge and cooldown management
# should be instantiated 1 for each skill (Q, R, Space, etc.), and
# can control the spawn of its own skills by itself


signal cast_started()

export var cooldown: = 3
export var charges: = 3
export var recharge_all_at_once: = false

var _charges_left: = charges

var skill: PackedScene
var caller: EntityBody
var options: = {}

var _instance: BaseSkill
var _cooldowns: = []


func execute() -> void:
	if _charges_left > 0:
		_instanciate_skill()
		_start_cooldown()


func cancel() -> void:
	_instance.cancel()


func _instanciate_skill() -> void:
	_instance = skill.instance()
	_instance.connect("cast_started", caller, "_on_cast_started")
	_instance.connect("cast_ended", caller, "_on_cast_ended")
	_instance.execute(self, caller, options)


func _start_cooldown() -> void:
	_charges_left -= 1
	var cd_timer = get_tree().create_timer(cooldown)
	cd_timer.connect("timeout", self, "_on_cooldown_timeout")
	_cooldowns.push_back(cd_timer)


func _on_cooldown_timeout() -> void:
	var cd_timer: SceneTreeTimer = _cooldowns.pop_front()
	
	if recharge_all_at_once:
		if _cooldowns.size() == 0:
			_charges_left = charges
	else:
		_charges_left += 1
