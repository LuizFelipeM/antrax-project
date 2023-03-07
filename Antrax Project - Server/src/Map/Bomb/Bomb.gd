extends RigidBody


signal caught_up(player)

onready var pick_up_range: = $PickUpRange/CollisionShape

var player: Player


#func _physics_process(delta: float) -> void:
#	_object_states.states = { M = transform.origin }


func _on_PickUpRange_body_entered(body: Node) -> void:
	if body is Player:
		player = body
		pick_up_range.disabled = true
		global_transform = Transform()
		get_parent().call_deferred("remove_child", self)
		player.call_deferred("add_child", self)
#		Enable bomb throw
		emit_signal("caught_up", player)


func _on_DeployDetection_area_entered(area: Area) -> void:
	 _set_can_cast_deploy(true)


func _on_DeployDetection_area_exited(area: Area) -> void:
	_set_can_cast_deploy(false)


func _set_can_cast_deploy(can_cast: bool) -> void:
	player.skills.state_machine.deploy_defuse.can_cast = can_cast
