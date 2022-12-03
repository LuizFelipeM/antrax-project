extends RigidBodySkillInstance


export var projectile_speed: = 15.0

#onready var blood: = preload("res://assets/particles/Blood/Blood.tscn")

var velocity: = Vector3.ZERO


func _physics_process(delta: float) -> void:
	transform.origin += velocity * projectile_speed * delta


func _on_Bullet_body_entered(body: Node) -> void:
#	var blood_instance = blood.instance()
#	blood_instance.global_transform.origin = transform.origin
#	get_tree().get_root().add_child(blood_instance)
	if buff:
		var instance = buff.instance()
		body.add_child(instance)
		instance.execute(body)
	_queue_free_skill()
