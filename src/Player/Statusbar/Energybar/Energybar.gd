tool
extends Sprite3D
class_name Energybar3D


onready var viewport: = $Viewport
onready var bar: = $Viewport/Energybar2D

var max_energy: = 100
var initial_energy: = 0


func _ready() -> void:
	texture = viewport.get_texture()


func update(value: int) -> void:
	bar.update_bar(value)
