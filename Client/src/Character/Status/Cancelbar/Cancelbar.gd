extends Spatial


export(Color) var fg_color: = Color("#1cad28")

onready var cancelbar: = $Viewport/Cancelbar2D


func _ready() -> void:
	cancelbar.get("custom_styles/fg").set_bg_color(fg_color)


func toggle_show_cancelbar() -> void:
	cancelbar.show()
	cancelbar.hide()
