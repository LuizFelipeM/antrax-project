extends MarginContainer


signal pressed()

onready var button: = $CenterContainer/Button


func set_icon(icon: Texture) -> void:
	button.icon = icon


func _on_Button_pressed() -> void:
	emit_signal("pressed")
