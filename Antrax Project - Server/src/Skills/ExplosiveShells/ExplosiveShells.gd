extends RigidBody


signal targeted(target)

const PROJECTILE_SPEED: = 20.0

onready var explosion_area: = $ExplosionArea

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


func _on_ExplosiveShells_body_entered(target: Node) -> void:
	target(target)
	if not target is Player or Teams.are_enemies(_caster, target):
		explode()
		remove()


func _on_DurationTimer_timeout() -> void:
	explode()
	remove()


func target(target: Node) -> void:
	rpc("explode")
	if target is Player:
		emit_signal("targeted", target)


func explode() -> void:
	var bodies: Array = explosion_area.get_overlapping_bodies()
	for target in bodies:
		target(target)


func remove() -> void:
	set_physics_process(false)
	rpc("remove")
	NodeHelper.safe_queue_free(self)
