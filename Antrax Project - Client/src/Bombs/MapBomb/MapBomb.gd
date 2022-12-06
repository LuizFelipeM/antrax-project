extends RigidBodySkillInstance


var bomb = load("res://src/Bombs/Bomb/Bomb.tscn")

export(Array, NodePath) var objective_areas

onready var grab_area_collision: = $GrabArea/GrabCollision

var _objective_areas: Array # Node array equivalent to _objective_areas of Bomb.tscn
var velocity: = Vector3.ZERO
var dropped: = false setget set_dropped


func _ready() -> void:
	_on_DroppedTimer_timeout()
	for area_path in objective_areas:
		_objective_areas.push_back(get_node(area_path))


func initialize(objective_areas: Array, is_dropped: = false) -> void:
	_objective_areas = objective_areas
	set_dropped(is_dropped)
	if is_dropped:
		apply_central_impulse(velocity * 7)
		get_tree().create_timer(0.8).connect("timeout", self, "_on_DroppedTimer_timeout")


func _on_DroppedTimer_timeout() -> void:
	set_dropped(false)


func set_dropped(is_dropped: bool) -> void:
	dropped = is_dropped
	grab_area_collision.disabled = is_dropped


func _on_GrabArea_body_entered(body: PlayerControllers) -> void:
	var instance = bomb.instance()
	instance.initialize(body, _objective_areas)
	body._skin.hold_point.add_child(instance)
	NodeHelper.safe_queue_free(self)
