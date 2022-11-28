extends RigidBody


export var throw_skill: PackedScene

var map_bomb = load("res://src/Map/MapBomb/MapBomb.tscn")
var _holder: PlayerControllers
var _objective_areas: Array # Node array equivalent to _objective_areas of MapBomb.tscn


func initialize(holder: PlayerControllers, objective_areas: Array) -> void:
	_holder = holder
	_objective_areas = objective_areas
	
	_holder.skill_manager.handler.register(
		'throw',
		throw_skill,
		{ bomb = self, objective_areas = _objective_areas }
	)
	_connect_objective_areas(objective_areas)


func _connect_objective_areas(objective_areas: Array) -> void:
	for area in objective_areas:
		area.connect("body_entered", self, "_on_ObjectiveArea_body_entered")
		area.connect("body_exited", self, "_on_ObjectiveArea_body_exited")


func _on_ObjectiveArea_body_entered(body: Node) -> void:
	print("Objective area entered")
	var instance = map_bomb.instance()
	instance.initialize(_objective_areas)
	get_tree().get_root().add_child(instance)
	NodeHelper.safe_queue_free(self)


func _on_ObjectiveArea_body_exited(body: Node) -> void:
	print("Objective area exited")
