extends Area


export var projectile_speed: = 15.0
export var time_to_live: = 1.0

var velocity: = Vector3.ZERO
var _should_destroy: = true


func _on_SimpleShot_body_entered(body):
	print("hit_simpleshot")
	emit_signal("hit", transform.origin)
	_should_destroy = false
	self.queue_free()


func _ready():
	_self_destruct()


func _physics_process(delta: float) -> void:
	transform.origin += velocity * delta


func _self_destruct():
	yield(get_tree().create_timer(time_to_live), "timeout")
	if _should_destroy:
		_should_destroy = false
		self.queue_free()
