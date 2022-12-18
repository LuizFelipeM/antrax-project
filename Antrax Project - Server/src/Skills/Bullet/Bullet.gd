extends RigidBody


var projectile_speed: = 15.0
var damage: = 10
var energy_gain: = 10

var caster: Node
var velocity: = Vector3.ZERO


func _physics_process(delta: float) -> void:
	transform.origin += velocity * projectile_speed * delta


func _on_Bullet_body_entered(body: Node) -> void:
	if body is Player:
		body.hit(-damage)
		caster.target_hit(energy_gain)
	NodeHelper.safe_queue_free(self)
