extends Node
class_name BaseSkill
# A base class for sub skill types, like Shot, AoE, etc.


signal cast_started(cast_timer, slow)
signal cast_ended()


export var skill: PackedScene
export var damage: = 10
export var heal: = 0
export var energy: = 5
export var cast_time: = 0.0
#export var can_chain_cast: = false
export(float, 0, 1) var slow_while_casting = 1
export var set_collision_layer: = true

var _instance: Spatial # Spatial/Area/RigidBody SkillInstance
var _already_hit: = []
var _caller: EntityBody # PlayerControllers
var _cast_timer: Timer


func execute(base_skill: Object, caller: EntityBody, options: = {}) -> void:
	_caller = caller
	if cast_time > 0:
		_cast_timer = _create_timer(cast_time)
		emit_signal("cast_started", _cast_timer, slow_while_casting)
		_cast_timer.connect("timeout", self, "_on_cast_time_timeout", [base_skill, options])
	else:
		_on_cast_time_timeout(base_skill)


func cancel() -> void:
	if _cast_timer:
		_cast_timer.stop()
		NodeHelper.safe_queue_free(_cast_timer)
		_cast_timer = null


func _create_timer(time: float) -> Timer:
	var timer: Timer = Timer.new() # XISTO Fix timer create
	timer.one_shot = true
	_caller.add_child(timer)
	timer.start(time)
	return timer


func _on_cast_time_timeout(base_skill: Object, options: = {}) -> void:
	NodeHelper.safe_queue_free(_cast_timer)
	emit_signal("cast_ended")
	_instanciate_skill(base_skill, options)
	_add_as_child()
	_execute(options)


func _execute(options: = {}) -> void:
	pass


func _instanciate_skill(base_skill: Object, options: = {}) -> void:
	_instance = skill.instance()
	if set_collision_layer:
		_instance.set_layer(Teams.get_enemy_team(_caller).collision_layer)
	if _instance.has_signal("body_entered"):
		_instance.connect("body_entered", self, "_on_body_entered")
	_instance.connect("queue_free_skill", self, "_on_queue_free_skill")
	_instance.execute(self, options)


func _on_queue_free_skill() -> void:
	NodeHelper.safe_queue_free(_instance)
	NodeHelper.safe_queue_free(self)


func _add_as_child() -> void:
	pass


func _on_body_entered(body: Node) -> void:
	if _apply_damage(body) or _apply_heal(body):
		_apply_energy()
		_instance.on_energy_applied(body)
	_instance.on_body_entered(body)


func _apply_damage(body: Node) -> bool:
	var should_damage: bool = (
		damage > 0 and
		body.has_method("handle_health_change") and
		not _already_hit.has(body.get_instance_id())
	)
	if should_damage:
		_already_hit.push_back(body.get_instance_id())
		body.handle_health_change(-damage)
	
	return should_damage


func _apply_heal(body: Node) -> bool:
	var should_heal: bool = (
		heal > 0 and
		body is EntityBody and
		body.has_method("handle_health_change") and
		Teams.get_team(body).name == Teams.get_team(_caller).name and
		not _already_hit.has(body.get_instance_id())
	)
	if should_heal:
		_already_hit.push_back(body.get_instance_id())
		body.handle_health_change(heal)
		
	return should_heal


func _apply_energy() -> void:
	if _caller != null and _caller.has_method("handle_energy_change"):
		_caller.handle_energy_change(energy)
