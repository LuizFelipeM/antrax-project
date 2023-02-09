extends RigidBody


const AFFECT_ENEMY_LIST: = [Teams.ENEMY, Teams.BOTH]
const AFFECT_ALLY_LIST: = [Teams.ALLY, Teams.BOTH]
const PROJECTILE_SPEED: = 15.0
const DISTANCE: = 20.0

# V = S/t
const DURATION: = PROJECTILE_SPEED/DISTANCE

var caster: Node
var velocity: = Vector3.ZERO


func _ready() -> void:
	set_as_toplevel(true)


func _physics_process(delta: float) -> void:
	transform.origin += velocity * PROJECTILE_SPEED * delta
	rpc_unreliable("update", transform)


func execute(references: Dictionary, player: KinematicBody) -> void:
	caster = player
	name = references.skill_name
	transform = references.transform
	velocity = -references.global_transform.basis.z
	_start_duration_timer()


func get_attributes() -> Dictionary:
	return Skills.get_attributes("Bullet")


func cancel() -> void:
	_remove()


func _start_duration_timer() -> void:
	NodeHelper.create_timer(DURATION, self)\
		.connect("timeout", self, "_on_DurationTimer_timeout")


func _on_DurationTimer_timeout() -> void:
	_remove()


func _on_Bullet_body_entered(body: Node) -> void:
	var attributes: = get_attributes()
	var gain_energy: = false
	
	if body != null and body is Player:
		if (
			Teams[attributes.Team] in AFFECT_ENEMY_LIST and
			body != caster and
			_get_team(caster).name != _get_team(body).name
		):
			gain_energy = true
			body.change_health(-attributes.Damage)
		
		if (
			Teams[attributes.Team] in AFFECT_ALLY_LIST and
			_get_team(caster).name == _get_team(body).name
		):
			gain_energy = true
			body.change_health(attributes.Heal)
	
	if gain_energy:
		caster.change_energy(attributes.EnergyGain)
	
	_remove()


func _get_team(body: Node) -> Dictionary:
	return Teams.PROPS.TEAM_1 if body.is_in_group(Teams.PROPS.TEAM_1.name) else Teams.PROPS.TEAM_2


func _remove() -> void:
	rpc("remove")
	NodeHelper.safe_queue_free(self)
