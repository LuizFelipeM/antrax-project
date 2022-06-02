extends Node


signal max_changed(new_max)
signal changed(new_amount)
signal depleted()

export var max_amount: = 10.0 setget set_max
onready var current: = 0.0 setget set_current


func _ready():
	initialize()


func set_max(new_max: float) -> void:
	max_amount = new_max
	max_amount = max(1, new_max)
	emit_signal("max_changed", max_amount)


func set_current(new_current: float) -> void:
	current = new_current
	current = clamp(current, 0, max_amount)
	emit_signal("changed", current)
	
	if current == 0:
		emit_signal("depleted")


func initialize() -> void:
	emit_signal("max_changed", max_amount)
	emit_signal("changed", current)


func start() -> void:
	get_tree().create_timer(max_amount).
	
