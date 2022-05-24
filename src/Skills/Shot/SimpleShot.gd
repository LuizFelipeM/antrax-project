extends Skill

export var projectile_speed: = 15.0

var velocity: = Vector3.ZERO


func _on_SimpleShot_body_entered(body: Node) -> void:
	_on_body_entered(body)
	_self_destruct(false)


func _ready() -> void:
	_self_destruct(true)


func _physics_process(delta: float) -> void:
	transform.origin += velocity * projectile_speed * delta
