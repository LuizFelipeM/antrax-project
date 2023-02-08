extends Area


var caster: Node
var _duration: = 0.13


func execute(references: Dictionary, player: KinematicBody) -> void:
	caster = player
	name = references.skill_name
	transform = references.transform
	_start_duration_timer()


func get_attributes() -> Dictionary:
	return Skills.get_attributes("Punch")


func cancel() -> void:
	_remove()


func _start_duration_timer() -> void:
	NodeHelper.create_timer(_duration, self)\
		.connect("timeout", self, '_on_DurationTimer_timeout')


func _on_DurationTimer_timeout() -> void:
	_remove()


func _on_Punch_body_entered(body: Node) -> void:
	if body != null and body is Player and body != caster and _get_team(caster).name != _get_team(body).name:
		body.hit(-get_attributes().Damage)
		caster.target_hit(get_attributes().EnergyGain)


func _get_team(body: Node) -> Dictionary:
	return Teams.PROPS.TEAM_1 if body.is_in_group(Teams.PROPS.TEAM_1.name) else Teams.PROPS.TEAM_2


func _remove() -> void:
	rpc("remove")
	NodeHelper.safe_queue_free(self)
