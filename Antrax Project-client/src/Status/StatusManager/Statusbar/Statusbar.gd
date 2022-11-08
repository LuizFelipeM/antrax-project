extends Spatial


onready var Statusbar: ProgressBar = $Viewport/Statusbar2D


func initialize(fg_styles: StyleBox, rect_size: Vector2) -> void:
	Statusbar.add_stylebox_override("fg", fg_styles)
#	Statusbar.get("custom_styles/fg").set_bg_color(fg_color)
	Statusbar.rect_size = rect_size
