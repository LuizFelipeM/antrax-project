extends RigidBody


signal caught_up(player)

onready var pick_up_range: = $PickUpRange/CollisionShape

var player: Player


#func _physics_process(delta: float) -> void:
#	_object_states.states = { M = transform.origin }


func _on_PickUpRange_body_entered(body: Node) -> void:
	if body is Player:
		pick_up_range.disabled = true
		emit_signal("caught_up", player)


func _on_DeployDetection_area_entered(area: Area) -> void:
#	player.
	pass
