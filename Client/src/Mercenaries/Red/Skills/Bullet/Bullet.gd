extends RigidBody


export var projectile_speed: = 15.0
var velocity: = Vector3.ZERO


func _physics_process(delta: float) -> void:
	transform.origin += velocity * projectile_speed * delta
