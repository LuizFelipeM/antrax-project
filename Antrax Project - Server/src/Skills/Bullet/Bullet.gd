extends RigidBody


signal cast_started(cast_time)
signal cast_ended()

var projectile_speed: = 15.0
var distance: = 20.0

# V = S/t
var _duration: = projectile_speed/distance

var caster: Node
var velocity: = Vector3.ZERO


func _ready() -> void:
	set_physics_process(false)
	set_as_toplevel(true)


func _physics_process(delta: float) -> void:
	transform.origin += velocity * projectile_speed * delta
	rpc_unreliable("update", transform)


func execute(skill_name: String, cast_point: Dictionary, player: KinematicBody) -> void:
	name = skill_name
	caster = player
	_start_cast(cast_point)
	_start_duration_timer()


func get_attributes() -> Dictionary:
	return Skills.get_attributes("Bullet")


func cancel() -> void:
	_remove()


func _start_cast(cast_point: Dictionary) -> void:
	var cast_time: float = get_attributes().CastTime
	emit_signal("cast_started", cast_time)
	NodeHelper.create_timer(cast_time, self)\
		.connect("timeout", self, "_on_CastTimer_timeout", [cast_point])


func _on_CastTimer_timeout(cast_point: Dictionary) -> void:
	Console.println(str("[_on_CastTimer_timeout] cast_point = ", cast_point))
	transform = cast_point.transform
	velocity = -cast_point.global_transform.basis.z
	set_physics_process(true)
	emit_signal("cast_ended")


func _start_duration_timer() -> void:
	NodeHelper.create_timer(_duration, self)\
		.connect("timeout", self, "_on_DurationTimer_timeout")


func _on_DurationTimer_timeout() -> void:
	_remove()


func _on_Bullet_body_entered(body: Node) -> void:
	if body != null and body is Player and body != caster and _get_team(caster).name != _get_team(body).name:
		body.hit(-get_attributes().Damage)
		caster.target_hit(get_attributes().EnergyGain)
	_remove()


func _get_team(body: Node) -> Dictionary:
	return Teams.PROPS.TEAM_1 if body.is_in_group(Teams.PROPS.TEAM_1.name) else Teams.PROPS.TEAM_2


func _remove() -> void:
	rpc("remove")
	NodeHelper.safe_queue_free(self)
