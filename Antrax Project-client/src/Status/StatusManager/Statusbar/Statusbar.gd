extends Spatial


onready var Statusbar: ProgressBar = $Viewport/Statusbar2D


func initialize(fg_styles: StyleBox, bg_styles: StyleBox, rect_size: Vector2) -> void:
	Statusbar.add_stylebox_override("fg", fg_styles)
	Statusbar.add_stylebox_override("bg", bg_styles)
	Statusbar.rect_size = rect_size
