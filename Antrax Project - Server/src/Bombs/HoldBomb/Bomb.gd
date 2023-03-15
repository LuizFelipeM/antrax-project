extends RigidBody


## Can't be preloaded because of cyclic reference
var world_bomb: = load("res://src/Bombs/WorldBomb/Bomb.tscn")

var objects_states_handler: = ObjectStatesHandler.new(self)
var object_states: = objects_states_handler.generate(self)

var player: Player


func throw(impulse_direction: Vector3) -> void:
	var game: = get_tree().get_root().get_node("Main/Game")
	var bomb: RigidBody = world_bomb.instance()
	bomb.global_transform = player.hold_point.global_transform
	bomb.throwned = true
	game.add_child(bomb)
	bomb.apply_central_impulse(impulse_direction * 5)
	rpc("throw")
	NodeHelper.safe_queue_free(self)


func _on_DeployDetection_area_entered(area: Area) -> void:
	 _set_can_cast_deploy(true)


func _on_DeployDetection_area_exited(area: Area) -> void:
	_set_can_cast_deploy(false)


func _set_can_cast_deploy(can_cast: bool) -> void:
	player.skills.state_machine.deploy_defuse.can_cast = can_cast


func remove() -> void:
	rpc("remove")
	NodeHelper.safe_queue_free(self)
