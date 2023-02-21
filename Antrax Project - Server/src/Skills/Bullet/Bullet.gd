extends RigidBody


const AFFECT_ENEMY_LIST: = [Teams.ENEMY, Teams.BOTH]
const AFFECT_ALLY_LIST: = [Teams.ALLY, Teams.BOTH]
const PROJECTILE_SPEED: = 15.0
const DISTANCE: = 20.0

# V = S/t
const DURATION: = PROJECTILE_SPEED/DISTANCE

var _direction: = Vector3.ZERO


func _ready() -> void:
	set_as_toplevel(true)
	GameState.set_state(self, {})


func physics_process(delta: float, state: = {}) -> Vector3:
	transform.origin += _direction * PROJECTILE_SPEED * delta
	return transform.origin


func execute(references: Dictionary) -> void:
	name = references.skill_name
	transform = references.transform
	_direction = -references.global_transform.basis.z


func _on_Bullet_body_entered(body: Node) -> void:
	remove()


func remove() -> void:
	set_physics_process(false)
	rpc("remove")
	NodeHelper.safe_queue_free(self)
