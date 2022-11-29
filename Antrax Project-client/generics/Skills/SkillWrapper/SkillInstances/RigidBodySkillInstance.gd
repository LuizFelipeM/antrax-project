extends RigidBody
class_name RigidBodySkillInstance
# The skill itself


signal queue_free_skill()


export var lifetime: = 5.0

var _skill # BaseSkill type, but currently in Godot 3.5.1 throw cyclic dependecy error


func _ready() -> void:
	if lifetime > 0:
		get_tree().create_timer(lifetime)\
			.connect("timeout", self, "_on_lifetime_timeout")


func _on_lifetime_timeout() -> void:
	_queue_free_skill()
	on_lifetime_timeout()


func _queue_free_skill() -> void:
	emit_signal("queue_free_skill")


func execute(skill: Node, options: = {}) -> void:
	_skill = skill


func set_layer(value: int) -> void:
	set_collision_mask_bit(value, true)


func on_body_entered(body: Node) -> void:
	pass


func on_energy_applied(body: Node) -> void:
	pass


func on_lifetime_timeout() -> void:
	pass
