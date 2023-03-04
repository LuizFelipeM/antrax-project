extends RigidBody


const PROJECTILE_SPEED: = 15.0
const DISTANCE: = 20.0

# V = S/t
const DURATION: = PROJECTILE_SPEED/DISTANCE

var _object_states: ObjectStates
var _direction: = Vector3.ZERO


func _ready() -> void:
	set_as_toplevel(true)


func _physics_process(delta: float) -> void:
	transform.origin += _direction * PROJECTILE_SPEED * delta
	_object_states.states = { M = transform.origin }


func execute(references: Dictionary) -> void:
	name = references.skill_name
	transform = references.transform
	_direction = -references.global_transform.basis.z
	_object_states = references.object_states


func _on_Bullet_body_entered(body: Node) -> void:
	remove()


func _on_DurationTimer_timeout() -> void:
	remove()


func remove() -> void:
	set_physics_process(false)
	rpc("remove")
	NodeHelper.safe_queue_free(self)
