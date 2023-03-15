extends Spatial


onready var states_handler: = ObjectsStatesHandler.new()

var player: KinematicEntity


func _physics_process(delta: float) -> void:
	states_handler.process(self, {
		M = "_on_Movement_update",
		R = "_on_Rotation_update"
	})


func _on_Movement_update(_state_key: String, _object_key: String, value: Vector3) -> void:
	global_transform.origin = value


func _on_Rotation_update(_state_key: String, _object_key: String, value: Quat) -> void:
	global_transform.basis = Basis(value)


sync func update(states: Dictionary) -> void:
	if states.keys().size() > 1:
		states_handler.add(states)


sync func throw() -> void:
	player.skin.hold_point.call_deferred("remove_child", self)
	get_tree().get_root().get_node("Main/Game").call_deferred("add_child", self)
	set_physics_process(true)


sync func add_to_player(id: int) -> void:
	var game: = get_parent()
	var node: = game.get_node_or_null(str("Players/", id))
	if node != null:
		player = node
		game.call_deferred("remove_child", self)
		player.skin.hold_point.call_deferred("add_child", self)
		transform = Transform()
		global_transform = Transform()
		set_physics_process(false)


sync func remove() -> void:
	NodeHelper.safe_queue_free(self)
