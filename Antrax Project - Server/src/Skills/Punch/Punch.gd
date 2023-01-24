extends Area

onready var attributes: = Skills.get_attributes("Punch")

var caster: Node

var duration: = 5.0


func _physics_process(delta: float) -> void:
	rpc_unreliable("update", transform)


func execute(skill_name: String, cast_point: Transform, player: KinematicBody) -> void:
	transform = cast_point
	name = skill_name
	caster = player
	_start_timer()


func _on_DurationTimer_timeout() -> void:
	remove()


func _start_timer() -> void:
	NodeHelper.create_timer(duration, self)\
		.connect("timeout", self, '_on_DurationTimer_timeout')


func _get_team(body: Node) -> Dictionary:
	return Teams.PROPS.TEAM_1 if body.is_in_group(Teams.PROPS.TEAM_1.name) else Teams.PROPS.TEAM_2


func _on_Punch_body_entered(body: Node) -> void:
	if body != null and body is Player and body != caster and _get_team(caster).name != _get_team(body).name:
		body.hit(-attributes.Damage)
		caster.target_hit(attributes.EnergyGain)


func remove() -> void:
	rpc("remove")
	NodeHelper.safe_queue_free(self)
