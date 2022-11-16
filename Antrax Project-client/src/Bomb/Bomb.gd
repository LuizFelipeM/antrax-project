extends Area


export(Array, NodePath) var objective_areas

onready var bomb_world: BombWorld = $BombWorld


func _on_Bomb_body_entered(body: Node) -> void:
	bomb_world.holder = body
	_connect_objective_areas()
	remove_child(bomb_world)
	body._skin.hold_point.add_child(bomb_world)
	bomb_world.set_owner(body._skin.hold_point)
	NodeHelper.safe_queue_free(self)


func _connect_objective_areas() -> void:
	for objective_area_path in objective_areas:
		var objective_area: Area = get_node(objective_area_path)
		objective_area.connect("body_entered", bomb_world, "_on_ObjectiveArea_body_entered")
		objective_area.connect("body_exited", bomb_world, "_on_ObjectiveArea_body_exited")
