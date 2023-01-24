extends RigidBody


onready var attributes: = Skills.get_attributes("Bullet")

var projectile_speed: = 15.0
var distance: = 20.0

# V = S/t
var _duration: = projectile_speed/distance

var caster: Node
var velocity: = Vector3.ZERO


func _ready() -> void:
	set_as_toplevel(true)


func _physics_process(delta: float) -> void:
	transform.origin += velocity * projectile_speed * delta
	rpc_unreliable("update", transform)


func execute(skill_name: String, cast_point: Transform, player: KinematicBody) -> void:
	transform = cast_point
	name = skill_name
	velocity = -cast_point.basis.z
	caster = player
	_start_timer()


func _start_timer() -> void:
	NodeHelper.create_timer(_duration, self)\
		.connect("timeout", self, '_on_DurationTimer_timeout')


func _on_DurationTimer_timeout() -> void:
	remove()


func _on_Bullet_body_entered(body: Node) -> void:
	if body != null and body is Player and body != caster and _get_team(caster).name != _get_team(body).name:
		body.hit(-attributes.Damage)
		caster.target_hit(attributes.EnergyGain)
	remove()


func _get_team(body: Node) -> Dictionary:
	return Teams.PROPS.TEAM_1 if body.is_in_group(Teams.PROPS.TEAM_1.name) else Teams.PROPS.TEAM_2


func remove() -> void:
	rpc("remove")
	NodeHelper.safe_queue_free(self)
