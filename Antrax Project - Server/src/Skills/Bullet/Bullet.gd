extends RigidBody


const PROJECTILE_SPEED: = 15.0
const DISTANCE: = 20.0

# V = S/t
const DURATION: = PROJECTILE_SPEED/DISTANCE

var _object_states: ObjectStates
var _direction: = Vector3.ZERO
var _caster: Player


func _ready() -> void:
	set_as_toplevel(true)


func _physics_process(delta: float) -> void:
	transform.origin += _direction * PROJECTILE_SPEED * delta
	_object_states.states = { M = transform.origin }


func execute(command: ExecuteSkillCommand) -> void:
	name = command.skill_name
	transform = command.transform
	_direction = -command.global_transform.basis.z
	_object_states = command.object_states
	_caster = command.caster


func _on_Bullet_body_entered(target: Node) -> void:
	if target is Player and Teams.get_team(_caster).name != Teams.get_team(target).name:
		remove()
	if not target is Player:
		remove()


func _on_DurationTimer_timeout() -> void:
	remove()


func remove() -> void:
	set_physics_process(false)
	rpc("remove")
	NodeHelper.safe_queue_free(self)
