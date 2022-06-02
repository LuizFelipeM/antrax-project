extends Spatial


export(Color) var fg_color: = Color("#1cad28")

onready var energybar: = $Viewport/Energybar2D


func _ready() -> void:
	energybar.get("custom_styles/fg").set_bg_color(fg_color)
