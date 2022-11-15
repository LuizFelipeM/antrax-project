extends Spatial
class_name BaseSkill


signal cooldown_timeout()

export var skill: PackedScene
export var queue_free_on_hit: = false
export var add_as_caller_child: = false

var _instance: BaseInstanceSkill
var _caller: EntityBody
var _already_hit: = []


func execute(caller: EntityBody) -> void:
	_caller = caller
	
	_instanciate_skill()
	_execute()
	
	if add_as_caller_child:
		_caller.add_child(_instance)
	else:
		get_tree().get_root().add_child(_instance)
		
	var cooldown_timer = get_tree().create_timer(_instance.cooldown)
	cooldown_timer.connect("timeout", self, "_on_cooldown_timeout")
	
	yield(cooldown_timer, "timeout")
	emit_signal("cooldown_timeout")
	NodeHelper.safe_queue_free(self)


func _instanciate_skill() -> void:
	_instance = skill.instance()
	_instance.set_layer(Teams.get_enemy_team(_caller).collision_layer)
	_instance.connect("body_entered", self, "_on_body_entered")


func _on_body_entered(body: Node) -> void:
	if body.has_method("handle_hit") and not _already_hit.has(body.get_instance_id()):
		_already_hit.push_back(body.get_instance_id())
		body.handle_hit(-_instance.damage)
		if _caller != null and _caller.has_method("handle_energy"):
			_caller.handle_energy(_instance.energy)
	
	if queue_free_on_hit:
		NodeHelper.safe_queue_free(_instance)


func _execute() -> void:
	pass


func _on_cooldown_timeout() -> void:
	pass
