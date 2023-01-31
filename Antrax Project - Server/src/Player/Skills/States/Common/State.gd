extends Node
class_name State


onready var state_machine: = _get_state_machine(self)

# Using the same class, i.e. State, as a type hint causes a memory leak in GDScript 1.0
var _parent = null


func _ready() -> void:
	yield(owner, "ready")
	var parent = get_parent()
	if not parent.is_in_group("state_machine"):
		_parent = parent


func unhandled_input(event: InputEvent) -> void:
	pass


func process(delta: float) -> void:
	pass


func physics_process(delta: float) -> void:
	pass


func enter(msg := {}) -> void:
	pass


func execute() -> void:
	pass


func exit() -> void:
	pass


func on_transitioned_msg() -> Dictionary:
	return {}


func _get_state_machine(node: Node) -> StateMachine:
	if node != null and not node.is_in_group("state_machine"):
		return _get_state_machine(node.get_parent())
	return node as StateMachine
