extends CollisionObject
class_name BaseInstanceSkill


export var damage: = 0
export var heal: = 0
export var energy: = 0
export var cooldown: = 0
export var duration: = 5
export var cast_time: = 0
export var can_move_while_casting: = false


func _ready() -> void:
	get_tree().create_timer(duration)\
		.connect("timeout", self, "_on_timer_timeout")


func set_layer(value: int) -> void:
	set_collision_mask_bit(value, true)


func _on_timer_timeout() -> void:
	NodeHelper.safe_queue_free(self)
