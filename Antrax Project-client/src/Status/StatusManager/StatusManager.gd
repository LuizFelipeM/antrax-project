extends Spatial
class_name StatusManager


signal status_max_changed(current_max_value)
signal status_changed(current_value)
signal status_depleated()

export(StyleBox) var fg_styles
export var statusbar_size: = Vector2(200, 23)
export var max_value: = 100.0
export var initial_value: = -1.0

onready var _statusbar: = $Statusbar
onready var _statusbar2D: = $Statusbar/Viewport/Statusbar2D
onready var _status_wrapper: = $StatusWrapper


func _ready() -> void:
	_status_wrapper.connect("changed", _statusbar2D, "set_value")
	_status_wrapper.connect("max_changed", _statusbar2D, "set_max")
	_status_wrapper.initialize(max_value, initial_value)
	_statusbar.initialize(fg_styles, statusbar_size)


func _on_StatusWrapper_depleted() -> void:
	emit_signal("status_depleated")


func _on_StatusWrapper_changed(current_value) -> void:
	emit_signal("status_changed", current_value)


func _on_StatusWrapper_max_changed(current_max_value) -> void:
	emit_signal("status_max_changed", current_max_value)


func update_max(value: float) -> void:
	_status_wrapper.update_max(value)


func update_current(value: float) -> void:
	_status_wrapper.update_current(value)
