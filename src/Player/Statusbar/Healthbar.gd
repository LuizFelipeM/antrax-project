tool
extends Sprite3D
class_name Healthbar3D


onready var bar: = $Viewport/Healthbar2D

export var max_health: = 100


func _ready() -> void:
	texture = $Viewport.get_texture()


func update(value: int) -> void:
	bar.update_bar(value)
