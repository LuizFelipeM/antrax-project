extends CollisionObject
class_name BaseInstanceSkill


export var damage: = 0
export var energy: = 0
export var cooldown: = 0
export var duration: = 5


func _ready() -> void:
	yield(get_tree().create_timer(duration), "timeout")
	NodeHelper.safe_queue_free(self)


func set_layer(value: int) -> void:
	set_collision_mask_bit(value, true)
