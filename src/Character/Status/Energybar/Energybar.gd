extends Spatial


export(Color) var fg_color: = Color("#1cad28")

onready var healthbar: = $Viewport/Energybar2D


func _ready() -> void:
	healthbar.get("custom_styles/fg").set_bg_color(fg_color)
