tool
extends Sprite3D
class_name Cancelationbar3D


onready var viewport: = $Viewport
onready var bar: = $Viewport/Energybar2D

var max_time: = 0


func _ready() -> void:
	texture = viewport.get_texture()


func update(value: bool) -> void:
	bar.update_bar(value)


func cancel() -> void:
	bar.cancel()
