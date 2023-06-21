extends RigidBody


signal targeted(target)

const PROJECTILE_SPEED: = 20.0

var _object_states: ObjectStates
var _direction: = Vector3.ZERO
var _caster: Player


func _physics_process(delta: float) -> void:
	transform.origin += _direction * PROJECTILE_SPEED * delta
	_object_states.states = { M = transform.origin }


func execute(dto: ExecuteSkillDto) -> void:
	set_as_toplevel(true)
	name = dto.skill_name
	transform = dto.transform
	global_transform.origin = dto.global_transform.origin
	global_rotation = dto.caster.global_rotation
	_direction = -dto.caster.global_transform.basis.z
	_object_states = dto.object_states
	_caster = dto.caster


func _on_Bullet_body_entered(target: Node) -> void:
	if target is Player:
		emit_signal("targeted", target)
	if not target is Player or Teams.are_enemies(_caster, target):
		remove()


func _on_DurationTimer_timeout() -> void:
	remove()


func remove() -> void:
	set_physics_process(false)
	rpc("remove")
	NodeHelper.safe_queue_free(self)
