extends Area


signal cast_started(cast_time)
signal cast_ended()

var caster: Node
var duration: = 5.0


func execute(skill_name: String, cast_point: Dictionary, player: KinematicBody) -> void:
	name = skill_name
	caster = player
	_start_cast(cast_point)
	_start_timer()


func get_attributes() -> Dictionary:
	return Skills.get_attributes("Bullet")


func cancel() -> void:
	_remove()


func _start_cast(cast_point: Dictionary) -> void:
	emit_signal("cast_started", get_attributes().CastTime)
	NodeHelper.create_timer(get_attributes().CastTime, self)\
		.connect("timeout", self, '_on_CastTimer_timeout', [cast_point])


func _on_CastTimer_timeout(cast_point: Dictionary) -> void:
	transform = cast_point.transform
	emit_signal("cast_ended")


func _start_timer() -> void:
	NodeHelper.create_timer(duration, self)\
		.connect("timeout", self, '_on_DurationTimer_timeout')


func _on_DurationTimer_timeout() -> void:
	_remove()


func _get_team(body: Node) -> Dictionary:
	return Teams.PROPS.TEAM_1 if body.is_in_group(Teams.PROPS.TEAM_1.name) else Teams.PROPS.TEAM_2


func _on_Punch_body_entered(body: Node) -> void:
	if body != null and body is Player and body != caster and _get_team(caster).name != _get_team(body).name:
		body.hit(-get_attributes().Damage)
		caster.target_hit(get_attributes().EnergyGain)


func _remove() -> void:
	rpc("remove")
	NodeHelper.safe_queue_free(self)
