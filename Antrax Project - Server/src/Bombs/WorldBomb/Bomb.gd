extends RigidBody


const HOLD_BOMB: = preload("res://src/Bombs/HoldBomb/Bomb.tscn")

onready var pick_up_range: = $PickUpRange/CollisionShape

var objects_states_handler: = ObjectStatesHandler.new(self)
var object_states: = objects_states_handler.generate(self)
var throwned: = false


func _ready() -> void:
	if throwned:
		pick_up_range.disabled = true
		get_tree().create_timer(1.5)\
			.connect("timeout", self, "_on_ThrowTimer_timeout")


func _physics_process(delta: float) -> void:
	object_states.states = {
		M = global_transform.origin,
		R = global_transform.basis.get_rotation_quat()
	}
	rpc_unreliable("update", objects_states_handler.process())


func _on_ThrowTimer_timeout() -> void:
	throwned = false
	pick_up_range.disabled = false


func _on_PickUpRange_body_entered(body: Node) -> void:
	if body is Player:
		set_physics_process(false)
		pick_up_range.disabled = true
		
		var bomb: = HOLD_BOMB.instance()
		bomb.player = body
		body.hold_point.add_child(bomb)
		
		rpc("add_to_player", body.id)
		NodeHelper.safe_queue_free(self)
