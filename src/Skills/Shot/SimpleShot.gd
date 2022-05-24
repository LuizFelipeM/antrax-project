extends RigidBody


export var damage: = 10
export var energy_generated: = 2
export var projectile_speed: = 15.0
export var time_to_live: = 1.0

var velocity: = Vector3.ZERO
var _caller: Node setget set_caller


func _on_SimpleShot_body_entered(body: Node) -> void:
	if body.has_method("handle_hit"):
		body.handle_hit(damage)
		if _caller != null and _caller.has_method("handle_energy"):
			_caller.handle_energy(energy_generated)
	queue_free()


func _ready() -> void:
	_self_destruct()


func _physics_process(delta: float) -> void:
	transform.origin += velocity * projectile_speed * delta


func _self_destruct():
	yield(get_tree().create_timer(time_to_live), "timeout")
	queue_free()

func set_caller(caller: Node):
	_caller = caller
