extends Spatial


signal status_max_changed(current_max_value)
signal status_changed(current_value)
signal status_depleated()

export(StyleBox) var fg_styles
export var statusbar_size: = Vector2(200, 23)
export var max_value: = 100.0
export var initial_value: = -1.0

onready var Statusbar: = $Statusbar
onready var Statusbar2D: = $Statusbar/Viewport/Statusbar2D
onready var StatusWrapper: = $StatusWrapper


func _ready() -> void:
	StatusWrapper.connect("changed", Statusbar2D, "set_value")
	StatusWrapper.connect("max_changed", Statusbar2D, "set_max")
	StatusWrapper.initialize(max_value, initial_value)
	Statusbar.initialize(fg_styles, statusbar_size)


func _on_StatusWrapper_depleted() -> void:
	emit_signal("status_depleated")


func _on_StatusWrapper_changed(current_value) -> void:
	emit_signal("status_changed", current_value)


func _on_StatusWrapper_max_changed(current_max_value) -> void:
	emit_signal("status_max_changed", current_max_value)
